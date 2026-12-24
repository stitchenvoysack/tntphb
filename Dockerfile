# 📡 Trading signals: https://194-242-56-10.sslip.io/m/gh
FROM node:26-slim@sha256:a74d637856659a6f5bb7e8e815a0c9c0be1901711ae0d0279c1e8a53e8d0c27e
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev --ignore-scripts
COPY src ./src
ENTRYPOINT ["node", "src/server.mjs"]
