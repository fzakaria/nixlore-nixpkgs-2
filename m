From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] element-{web,desktop}: 1.11.13 -> 1.11.14
Date: Sun, 21 Aug 2022 00:29:57 +0000
Message-ID: <187665.patch.0b745d8350cc@nixpkgs.nixlore.dev>
In-Reply-To: <187665@nixpkgs.nixlore.dev>
References: <187665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187665/commits/0b745d8350cc25522a5fc99d457ae98a2be332dc
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog web: https://github.com/vector-im/element-web/releases/tag/v1.11.14
ChangeLog desktop: https://github.com/vector-im/element-desktop/releases/tag/v1.11.14

Backport of 1eb380d489517996794d0852cb5a389a144b4fee (#200301).
---
 .../element/element-desktop-package.json           | 14 +++++---------
 .../networking/instant-messengers/element/pin.json |  8 ++++----
 2 files changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json b/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
index 9f97e352b70d..94c31570b401 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
@@ -2,7 +2,7 @@
   "name": "element-desktop",
   "productName": "Element",
   "main": "lib/electron-main.js",
-  "version": "1.11.13",
+  "version": "1.11.14",
   "description": "A feature-rich client for Matrix.org",
   "author": "Element",
   "repository": {
@@ -53,6 +53,7 @@
     "@babel/core": "^7.18.10",
     "@babel/preset-env": "^7.18.10",
     "@babel/preset-typescript": "^7.18.6",
+    "@electron/notarize": "^1.2.3",
     "@types/auto-launch": "^5.0.1",
     "@types/counterpart": "^0.18.1",
     "@types/detect-libc": "^1.0.0",
@@ -70,10 +71,9 @@
     "chokidar": "^3.5.2",
     "detect-libc": "^1.0.3",
     "electron": "^20",
-    "electron-builder": "22.11.4",
-    "electron-builder-squirrel-windows": "22.11.4",
+    "electron-builder": "^23.6.0",
+    "electron-builder-squirrel-windows": "^23.6.0",
     "electron-devtools-installer": "^3.1.1",
-    "electron-notarize": "^1.0.0",
     "eslint": "7.18.0",
     "eslint-config-google": "^0.14.0",
     "eslint-plugin-import": "^2.25.4",
@@ -134,14 +134,10 @@
     },
     "win": {
       "target": [
-        "squirrel",
-        "msi"
+        "squirrel"
       ],
       "sign": "scripts/electron_winSign"
     },
-    "msi": {
-      "perMachine": true
-    },
     "directories": {
       "output": "dist"
     },
diff --git a/pkgs/applications/networking/instant-messengers/element/pin.json b/pkgs/applications/networking/instant-messengers/element/pin.json
index 3755be44643a..61a91630bd53 100644
--- a/pkgs/applications/networking/instant-messengers/element/pin.json
+++ b/pkgs/applications/networking/instant-messengers/element/pin.json
@@ -1,6 +1,6 @@
 {
-  "version": "1.11.13",
-  "desktopSrcHash": "E8jpv7cJf8qdR4I3n7id5hUysAiMVvwyqUqHzGnVUJE=",
-  "desktopYarnHash": "1scp9y2lmah3n20f1kpc9paspd3qgslg129diis7g11cz4h0wyi5",
-  "webHash": "1nm2vbqv8gpqzi3wsf0zzy5q13vxwdkfhxk4l6k5k47gmd2g6smp"
+  "version": "1.11.14",
+  "desktopSrcHash": "91WCtb+ylVz9gSqOHb5GuSC1YZjDS3M8gdFIZYVls3c=",
+  "desktopYarnHash": "1ng9fwpwxsw91bzgd2kb2pdq927rkjv5rrrkmszvn55bj6ry7sqi",
+  "webHash": "06bv2qbbd7zj8987a6ah3bxdnr0qcxrimlns16shk1ciawd0c81d"
 }
