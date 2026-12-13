#https://cloud.google.com/cloud-build/docs/deploying-builds/deploy-firebase
# Not used by cloudbuild.yaml, which deploys with the pinned Firebase CLI image
# (us-docker.pkg.dev/firebase-cli/us/firebase:15.21.0). The Firebase CLI is
# pinned here to match; Node is the newest LTS release.
FROM node:lts-slim
# install Firebase CLI
RUN npm install -g firebase-tools@15.21.0 && npm cache clean --force

ENTRYPOINT ["/usr/local/bin/firebase"]
