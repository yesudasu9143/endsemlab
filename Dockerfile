FROM eclipse-temurin:21-jdk
WORKDIR /app
COPY . /app
RUN ./mvnw clean package -DskipTests
EXPOSE 8081
ENTRYPOINT ["java","-jar","target/carrental.jar"]
