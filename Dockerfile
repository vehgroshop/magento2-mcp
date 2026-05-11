FROM node:20-alpine

WORKDIR /app

# Install dependencies first (layer-cached unless package.json changes)
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

# Copy server source
COPY mcp-server.js ./

# MCP servers communicate over stdio — no port needed
ENTRYPOINT ["node", "mcp-server.js"]
