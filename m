From: "bdeenm" <50838159+bdeenm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add files via upload
Date: Mon, 01 Mar 2021 10:12:50 +0000
Message-ID: <114734.patch.60948312d5ba@nixpkgs.nixlore.dev>
In-Reply-To: <114734@nixpkgs.nixlore.dev>
References: <114734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114734/commits/60948312d5ba557952a11e8feb5f320a2caabfe9
X-GitHub-Login: bdeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update stm32cubemx version
---
 pkgs/development/tools/misc/stm32cubemx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/stm32cubemx/default.nix b/pkgs/development/tools/misc/stm32cubemx/default.nix
index 3b754e4c91bb..749def2a208d 100644
--- a/pkgs/development/tools/misc/stm32cubemx/default.nix
+++ b/pkgs/development/tools/misc/stm32cubemx/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, requireFile, makeDesktopItem, libicns, imagemagick, jre, fetchzip }:
 
 let
-  version = "6.0.1";
+  version = "6.1.1";
   desktopItem = makeDesktopItem {
     name = "stm32CubeMX";
     exec = "stm32cubemx";
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   src = fetchzip {
     url = "https://sw-center.st.com/packs/resource/library/stm32cube_mx_v${builtins.replaceStrings ["."] [""] version}.zip";
-    sha256 = "15vxca1pgpgxgiz4wisrw0lylffdwnn4n46z9n0q37f8hmzlrk8f";
+    sha256 = "0hkak00ssk0vv9b4yszqkrczqd77kgnmp2pzsmk3vr4jxz1ld3a9";
     stripRoot= false;
   };
 
