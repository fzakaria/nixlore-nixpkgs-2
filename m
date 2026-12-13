From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxyman: 26.3.0 -> 26.4.0
Date: Sun, 13 Dec 2026 18:08:16 +0000
Message-ID: <601955.patch.ff64a6adbaf7@nixpkgs.nixlore.dev>
In-Reply-To: <601955@nixpkgs.nixlore.dev>
References: <601955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601955/commits/ff64a6adbaf765161d668860c8fbb194e06b38e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxyman/darwin.nix | 4 ++--
 pkgs/by-name/pr/proxyman/linux.nix  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/proxyman/darwin.nix b/pkgs/by-name/pr/proxyman/darwin.nix
index 857a0532591c..6e9679bae337 100644
--- a/pkgs/by-name/pr/proxyman/darwin.nix
+++ b/pkgs/by-name/pr/proxyman/darwin.nix
@@ -9,13 +9,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "26.5.1";
+  version = "26.7.0";
   # Keep update tools from treating the wrapper as the source package.
   pos = __curPos;
 
   src = fetchurl {
     url = "https://github.com/ProxymanApp/Proxyman/releases/download/${finalAttrs.version}/Proxyman_${finalAttrs.version}.dmg";
-    hash = "sha256-MaAsGEpECuwRoT2XGjLl/Ziv9isFjKxOZ1aIdFLEtqA=";
+    hash = "sha256-0bKqKBPbXyBHh8N89WOwithr/mcPaZP2ZZ7fNBohFU0=";
   };
 
   sourceRoot = ".";
diff --git a/pkgs/by-name/pr/proxyman/linux.nix b/pkgs/by-name/pr/proxyman/linux.nix
index a58bd56d50a1..634d6afb8bdc 100644
--- a/pkgs/by-name/pr/proxyman/linux.nix
+++ b/pkgs/by-name/pr/proxyman/linux.nix
@@ -7,11 +7,11 @@
   meta,
 }:
 let
-  version = "26.3.0";
+  version = "26.4.0";
 
   src = fetchurl {
     url = "https://github.com/ProxymanApp/proxyman-windows-linux/releases/download/${version}/Proxyman-${version}.AppImage";
-    hash = "sha256-l8Iv3tNoWBkpktLQbFUPI5dSwQn25R4yRK1GdRsXz4E=";
+    hash = "sha256-aX59/dasMe06gfAK7fCvx78mUCfDjoGcINJ97+QYyhQ=";
   };
 
   appimageContents = appimageTools.extract {
