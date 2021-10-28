From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uim: 1.8.8 -> 1.8.9.b.20210104
Date: Thu, 28 Oct 2021 15:44:17 +0000
Message-ID: <143408.patch.fa7d407cac9c@nixpkgs.nixlore.dev>
In-Reply-To: <143408@nixpkgs.nixlore.dev>
References: <143408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143408/commits/fa7d407cac9c0cadd3defed767d3c6959fef21e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/uim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
index 9336d5429c12..0ff502f1accb 100644
--- a/pkgs/tools/inputmethods/uim/default.nix
+++ b/pkgs/tools/inputmethods/uim/default.nix
@@ -38,7 +38,7 @@ assert withFFI -> libffi != null;
 assert withMisc -> libeb != null;
 
 stdenv.mkDerivation rec {
-  version = "1.8.8";
+  version = "1.8.9.b.20210104";
   pname = "uim";
 
   src = fetchFromGitHub {
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     repo = "uim";
     rev = "2c0958c9c505a87e70e344c2192e2e5123c71ea5";
     fetchSubmodules = true;
-    sha256 = "1hkjxi5r49gcna37m3jvykny5hz9ram4y8a3q7lw4qzr52mz9pdp";
+    sha256 = "sha256-t930qyj5Y8LpwUMhT6rK6cPi7fRbjnqGsuwlkkvscsI=";
   };
 
   nativeBuildInputs = [
