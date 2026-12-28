# Stage 1: Build
FROM golang:1.27-alpine AS builder
WORKDIR /app
COPY go.mod main.go ./
RUN go build -o go-api main.go

# Stage 2: Minimal Runtime
FROM alpine:latest
WORKDIR /root/
COPY --from=builder /app/go-api .
EXPOSE 8080
CMD ["./go-api"]
