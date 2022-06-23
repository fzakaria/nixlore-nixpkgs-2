From: "Thomas" <thomas@mcth.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Updating enpass to 6.8.1
Date: Thu, 23 Jun 2022 11:39:23 +0000
Message-ID: <178715.patch.0d1fbd81752b@nixpkgs.nixlore.dev>
In-Reply-To: <178715@nixpkgs.nixlore.dev>
References: <178715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178715/commits/0d1fbd81752b9402b833c2e55b728ebd41a25007
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/enpass/data.json   | 6 +++---
 pkgs/tools/security/enpass/default.nix | 3 ++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/enpass/data.json b/pkgs/tools/security/enpass/data.json
index 20d252bce580..e7c3d9eba8db 100644
--- a/pkgs/tools/security/enpass/data.json
+++ b/pkgs/tools/security/enpass/data.json
@@ -1,8 +1,8 @@
 {
   "amd64": {
-    "path": "pool/main/e/enpass/enpass_6.6.1.809_amd64.deb",
-    "sha256": "b1b9bd67653c3163bd80b340150ecf123552cbe4af23c350fbadea8ffd7939ba",
-    "version": "6.6.1.809"
+    "path": "pool/main/e/enpass/enpass_6.8.1.1063_amd64.deb",
+    "sha256": "QrM/gQHn49zcxoCcXn2xPtH2xgRd2ljDrjBFsxkXxAo=",
+    "version": "6.8.1.1063"
   },
   "i386": {
     "path": "pool/main/e/enpass/enpass_5.6.9_i386.deb",
diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
index 00c161eeb730..50c1ef0a434c 100644
--- a/pkgs/tools/security/enpass/default.nix
+++ b/pkgs/tools/security/enpass/default.nix
@@ -2,7 +2,8 @@
 , glib, libGLU, libGL, libpulseaudio, zlib, dbus, fontconfig, freetype
 , gtk3, pango
 , makeWrapper , python3Packages, lib
-, lsof, curl, libuuid, cups, mesa, xz, libxkbcommon
+, lsof, curl, libuuid, cups, mesa, xz, libxkbcommon, libcap
+, xcbutilwm, xcbutilimage, xcbutilkeysyms, xcbutilrenderutil
 }:
 
 let
