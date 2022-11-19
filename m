From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdal: 3.5.2 -> 3.6.0
Date: Sat, 19 Nov 2022 01:37:17 +0000
Message-ID: <201834.patch.877adf3073d7@nixpkgs.nixlore.dev>
In-Reply-To: <201834@nixpkgs.nixlore.dev>
References: <201834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201834/commits/877adf3073d701cc4a4cc13a54e74ab0695d0d7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index 382806005da1..bc1b5724033b 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -61,13 +61,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gdal";
-  version = "3.5.2";
+  version = "3.6.0";
 
   src = fetchFromGitHub {
     owner = "OSGeo";
     repo = "gdal";
     rev = "v${version}";
-    sha256 = "sha256-jtAFI1J64ZaTqIljqQL1xOiTGC79AZWcIgidozWczMM=";
+    sha256 = "sha256-fgwxmSs91otLFmUyo4Z0s1Ry5TfNeVXF6vzHjWOlViM=";
   };
 
   nativeBuildInputs = [
