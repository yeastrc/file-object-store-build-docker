
#  Docker image for building file-object-store.
#
#  Java 25 (Eclipse Temurin) + Ant. Gradle is provided by the Gradle wrapper in the
#  project, so it is NOT installed here. file-object-store has no front_end, so (unlike
#  the limelight/proxl build images) no Node is installed. The grgit plugin reads git
#  info via JGit, so no git binary is required either.

FROM eclipse-temurin:25-jdk

#  ant: the CI build entrypoint (ant -f ant_build_all.xml)
RUN apt-get update && \
    DEBIAN_FRONTEND="noninteractive" apt-get -y install \
      ant unzip ca-certificates && \
    rm -rf /var/lib/apt/lists/*

#  JAVA_HOME is already the JDK 25 home (set by the eclipse-temurin base image).
RUN java -version && javac -version && ant -version
