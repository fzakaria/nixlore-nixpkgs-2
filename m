From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openjpeg: fix typo
Date: Fri, 23 Sep 2022 16:28:29 +0000
Message-ID: <192644.patch.02c85e57b96e@nixpkgs.nixlore.dev>
In-Reply-To: <192644@nixpkgs.nixlore.dev>
References: <192644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192644/commits/02c85e57b96eae7c3fe841d16b4e2a351b2d607a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: superherointj <5861043+superherointj@users.noreply.github.com>
---
 pkgs/development/libraries/openjpeg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openjpeg/default.nix b/pkgs/development/libraries/openjpeg/default.nix
index 05ab1e529e2c..8dd2415433a6 100644
--- a/pkgs/development/libraries/openjpeg/default.nix
+++ b/pkgs/development/libraries/openjpeg/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "dev" ];
 
   patches = [
-    # modernise cmake files, also fixes them for mutliple outputs
+    # modernise cmake files, also fixes them for multiple outputs
     (fetchpatch {
       url = "https://github.com/uclouvain/openjpeg/pull/1424.patch";
       sha256 = "sha256-CxVRt1u4HVOMUjWiZ2plmZC29t/zshCpSY+N4Wlrlvg=";
