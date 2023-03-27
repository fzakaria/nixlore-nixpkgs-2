From: "Bill Ewanick" <bill@ewanick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemmy: 0.17.1 -> 0.17.2
Date: Mon, 27 Mar 2023 18:56:29 +0000
Message-ID: <223428.patch.81708fc4232d@nixpkgs.nixlore.dev>
In-Reply-To: <223428@nixpkgs.nixlore.dev>
References: <223428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223428/commits/81708fc4232db0a1763e06a05e59c209fd2ded06
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/lemmy/package.json | 54 ++++++++++++------------
 pkgs/servers/web-apps/lemmy/pin.json     | 10 ++---
 pkgs/servers/web-apps/lemmy/update.sh    |  2 +-
 3 files changed, 33 insertions(+), 33 deletions(-)

diff --git a/pkgs/servers/web-apps/lemmy/package.json b/pkgs/servers/web-apps/lemmy/package.json
index 7f7abbdb4afc..5ba480ea5cf5 100644
--- a/pkgs/servers/web-apps/lemmy/package.json
+++ b/pkgs/servers/web-apps/lemmy/package.json
@@ -1,7 +1,7 @@
 {
   "name": "lemmy-ui",
   "description": "An isomorphic UI for lemmy",
-  "version": "0.17.1",
+  "version": "0.17.2",
   "author": "Dessalines <tyhou13@gmx.com>",
   "license": "AGPL-3.0",
   "scripts": {
@@ -17,13 +17,13 @@
   },
   "repository": "https://github.com/LemmyNet/lemmy-ui",
   "dependencies": {
-    "@babel/plugin-proposal-decorators": "^7.20.13",
-    "@babel/plugin-transform-runtime": "^7.19.6",
-    "@babel/plugin-transform-typescript": "^7.20.13",
+    "@babel/plugin-proposal-decorators": "^7.21.0",
+    "@babel/plugin-transform-runtime": "^7.21.0",
+    "@babel/plugin-transform-typescript": "^7.21.0",
     "@babel/preset-env": "7.20.2",
-    "@babel/preset-typescript": "^7.18.6",
-    "@babel/runtime": "^7.20.13",
-    "autosize": "^5.0.2",
+    "@babel/preset-typescript": "^7.21.0",
+    "@babel/runtime": "^7.21.0",
+    "autosize": "^6.0.1",
     "babel-loader": "^9.1.2",
     "babel-plugin-inferno": "^6.6.0",
     "check-password-strength": "^2.0.7",
@@ -34,18 +34,18 @@
     "css-loader": "^6.7.3",
     "emoji-short-name": "^2.0.0",
     "express": "~4.18.2",
-    "html-to-text": "^9.0.3",
-    "i18next": "^22.4.9",
-    "inferno": "^8.0.5",
-    "inferno-create-element": "^8.0.5",
+    "html-to-text": "^9.0.4",
+    "i18next": "^22.4.10",
+    "inferno": "^8.0.6",
+    "inferno-create-element": "^8.0.6",
     "inferno-helmet": "^5.2.1",
-    "inferno-hydrate": "^8.0.5",
+    "inferno-hydrate": "^8.0.6",
     "inferno-i18next-dess": "0.0.2",
-    "inferno-router": "^8.0.5",
-    "inferno-server": "^8.0.5",
+    "inferno-router": "^8.0.6",
+    "inferno-server": "^8.0.6",
     "isomorphic-cookie": "^1.2.4",
     "jwt-decode": "^3.1.2",
-    "lemmy-js-client": "0.17.0-rc.62",
+    "lemmy-js-client": "0.17.2-rc.1",
     "markdown-it": "^13.0.1",
     "markdown-it-container": "^3.0.0",
     "markdown-it-footnote": "^3.0.3",
@@ -58,8 +58,8 @@
     "register-service-worker": "^1.7.2",
     "run-node-webpack-plugin": "^1.3.0",
     "rxjs": "^7.8.0",
-    "sanitize-html": "^2.8.1",
-    "sass": "^1.57.1",
+    "sanitize-html": "^2.10.0",
+    "sass": "^1.58.3",
     "sass-loader": "^13.2.0",
     "serialize-javascript": "^6.0.1",
     "tippy.js": "^6.3.7",
@@ -71,35 +71,35 @@
     "websocket-ts": "^1.1.1"
   },
   "devDependencies": {
-    "@babel/core": "^7.20.12",
+    "@babel/core": "^7.21.0",
     "@types/autosize": "^4.0.0",
-    "@types/express": "^4.17.16",
+    "@types/express": "^4.17.17",
     "@types/html-to-text": "^9.0.0",
     "@types/markdown-it": "^12.2.3",
     "@types/markdown-it-container": "^2.0.5",
-    "@types/node": "^18.11.18",
+    "@types/node": "^18.14.0",
     "@types/node-fetch": "^2.6.2",
     "@types/sanitize-html": "^2.8.0",
     "@types/serialize-javascript": "^5.0.1",
     "@types/toastify-js": "^1.11.1",
-    "@typescript-eslint/eslint-plugin": "^5.49.0",
-    "@typescript-eslint/parser": "^5.49.0",
+    "@typescript-eslint/eslint-plugin": "^5.53.0",
+    "@typescript-eslint/parser": "^5.53.0",
     "bootstrap": "^5.2.3",
     "bootswatch": "^5.2.3",
-    "eslint": "^8.33.0",
+    "eslint": "^8.34.0",
     "eslint-plugin-inferno": "^7.32.1",
     "eslint-plugin-prettier": "^4.2.1",
     "husky": "^8.0.3",
     "import-sort-style-module": "^6.0.0",
-    "lint-staged": "^13.1.0",
-    "prettier": "^2.8.3",
+    "lint-staged": "^13.1.2",
+    "prettier": "^2.8.4",
     "prettier-plugin-import-sort": "^0.0.7",
     "prettier-plugin-organize-imports": "^3.2.2",
-    "prettier-plugin-packagejson": "^2.4.2",
+    "prettier-plugin-packagejson": "^2.4.3",
     "rimraf": "^4.1.2",
     "sortpack": "^2.3.3",
     "style-loader": "^3.3.1",
-    "terser": "^5.16.2",
+    "terser": "^5.16.4",
     "typescript": "^4.9.5",
     "webpack-dev-server": "4.11.1"
   },
diff --git a/pkgs/servers/web-apps/lemmy/pin.json b/pkgs/servers/web-apps/lemmy/pin.json
index 05960e62965d..b2a1f1923ce6 100644
--- a/pkgs/servers/web-apps/lemmy/pin.json
+++ b/pkgs/servers/web-apps/lemmy/pin.json
@@ -1,7 +1,7 @@
 {
-  "version": "0.17.1",
-  "serverSha256": "sha256-2pSa3IvmEoZbDS3U0yvZfocpgmoHJKm6n2ggPCCXtxY=",
-  "serverCargoSha256": "sha256-uVqRuOSr5Smjpe/HUhIebrBaxJNdMOzHrtQkzTKsLC8=",
-  "uiSha256": "sha256-JehU0Bk0S1qjYRlQSQzQOYSLUScDAAbKp8O9zH40XRc=",
-  "uiYarnDepsSha256": "sha256-AeY6k1qkubTefUofq9ISzXq3huNWHoSpQFFRgCMdFhQ="
+  "version": "0.17.2",
+  "serverSha256": "sha256-fkpMVm52XLyrk9RfzJpthT8fctIilawAIgfK+4TXHvU=",
+  "serverCargoSha256": "sha256-AC6EP612uaeGfqHbrHrz89h0tsNlMceEg6GxEsm1QMA=",
+  "uiSha256": "sha256-0Zhm6Jgc6rlN4c7ryRnR45+fZEdzQhuOXSwU8Wz0D5g=",
+  "uiYarnDepsSha256": "sha256-aZAclSaFZJvuK+FpCBWboGaVEOEJTxq2jnWk0A6iAFw="
 }
diff --git a/pkgs/servers/web-apps/lemmy/update.sh b/pkgs/servers/web-apps/lemmy/update.sh
index 2df3f9e88d06..a2657025a0e2 100755
--- a/pkgs/servers/web-apps/lemmy/update.sh
+++ b/pkgs/servers/web-apps/lemmy/update.sh
@@ -14,7 +14,7 @@ const latest_rev = $(curl -q https://api.github.com/repos/${owner}/${server_repo
   jq -r '.tag_name')
 const latest_version = $(echo $latest_rev)
 const current_version = $(jq -r '.version' $directory/pin.json)
-if ($latest_version === $current_version) {
+if (latest_version === $current_version) {
   echo "lemmy is already up-to-date"
   return 0
 } else {
