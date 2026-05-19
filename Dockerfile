FROM node:18-alpine

# Set the working directory
WORKDIR /app

# Copy the package.json file
COPY package.json ./

# Install the dependencies (this bypasses the lockfile error)
RUN npm install

# Copy the rest of the files
COPY . .

# Start the adapter
CMD ["npm", "start"]
