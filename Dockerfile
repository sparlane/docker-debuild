# Dockerfile for building Ubuntu packages for the resolute release.
FROM ubuntu:resolute

RUN apt update && apt install -y ca-certificates curl gnupg apt-transport-https

RUN curl https://apt.canterburyairpatrol.org/repository.key -o /etc/apt/trusted.gpg.d/canterburyairpatrol.asc

COPY setup-tz.sh /
RUN /bin/bash /setup-tz.sh

COPY sources-list /etc/apt/sources.list.d/extra-sources.list
RUN apt-get update && apt-get install -y --no-install-recommends \
  devscripts \
  equivs \
  rsync \
  locales \
  fakeroot \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/*

VOLUME /package

COPY packagebuild /usr/local/bin/
COPY devscripts /root/.devscripts

RUN chmod 755 /usr/local/bin/packagebuild
ENTRYPOINT ["packagebuild"]
