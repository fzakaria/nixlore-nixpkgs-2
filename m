From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-{web,desktop}: 1.11.8 -> 1.11.10
Date: Mon, 24 Oct 2022 09:00:57 +0000
Message-ID: <197516.patch.8e5e961e14e2@nixpkgs.nixlore.dev>
In-Reply-To: <197516@nixpkgs.nixlore.dev>
References: <197516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197516/commits/8e5e961e14e229211fcb942a830f57bb100b823d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/vector-im/element-web/releases/tag/v1.11.10
  & https://github.com/vector-im/element-web/releases/tag/v1.11.9

Corresponding `master` change: 6302d8f8068a04c2886faa6bed95e3ffb98d45ff
(#195709).
---
 .../element/element-desktop-package.json                  | 3 ++-
 .../networking/instant-messengers/element/pin.json        | 8 ++++----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json b/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
index fcdad8ba7320..adbfe160bfc7 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop-package.json
@@ -2,7 +2,7 @@
   "name": "element-desktop",
   "productName": "Element",
   "main": "lib/electron-main.js",
-  "version": "1.11.5",
+  "version": "1.11.10",
   "description": "A feature-rich client for Matrix.org",
   "author": "Element",
   "repository": {
@@ -55,6 +55,7 @@
     "@babel/preset-typescript": "^7.18.6",
     "@types/auto-launch": "^5.0.1",
     "@types/counterpart": "^0.18.1",
+    "@types/detect-libc": "^1.0.0",
     "@types/jest": "^28",
     "@types/minimist": "^1.2.1",
     "@types/mkdirp": "^1.0.2",
diff --git a/pkgs/applications/networking/instant-messengers/element/pin.json b/pkgs/applications/networking/instant-messengers/element/pin.json
index c63cb4771035..9b21a1c7ecd4 100644
--- a/pkgs/applications/networking/instant-messengers/element/pin.json
+++ b/pkgs/applications/networking/instant-messengers/element/pin.json
@@ -1,6 +1,6 @@
 {
-  "version": "1.11.8",
-  "desktopSrcHash": "l6IwztPEPSo3WgdUBPO4ZNgfoLts8NaqvoHekAhfVGg=",
-  "desktopYarnHash": "105xj2xwc9g8cfiby0x93gy8w8w5c76mzzxck5mgvawcc6qpvmrc",
-  "webHash": "sha256-4cHGtefZYaCyyPz/Wx0cVtxRjNarLrt1oxnoZmtRNog="
+  "version": "1.11.10",
+  "desktopSrcHash": "cywTZ5OgKaFkHh3i3KLfb8HH8ZlIAOY3Xn2WHyY0fNM=",
+  "desktopYarnHash": "1xwnw9hbbrr72xs2d43qwhbmhfk3w4z80cipyrmdj5y248y8sz84",
+  "webHash": "0jk39yiz86yql99fnwzmr9qvp23x215r0d0qg7dgblqs7zy56f0m"
 }
