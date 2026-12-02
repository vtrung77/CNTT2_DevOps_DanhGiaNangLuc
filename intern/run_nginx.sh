#!/bin/sh
docker rm -f web-static 2>/dev/null || true

docker run -d \
  --name web-static \
  --restart on-failure:3 \
  -p 8084:80 \
  -v "./intern/site:/usr/share/nginx/html:ro" \
  nginx:1.27-alpine
