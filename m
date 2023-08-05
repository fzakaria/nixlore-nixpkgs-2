From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfhummus: 4.5.9 -> 4.5.10
Date: Sat, 05 Aug 2023 12:37:11 +0000
Message-ID: <247329.patch.8d6b40e898dc@nixpkgs.nixlore.dev>
In-Reply-To: <247329@nixpkgs.nixlore.dev>
References: <247329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247329/commits/8d6b40e898dccce04795d9ddc25fd9fc825899fa
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pdfhummus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pdfhummus/default.nix b/pkgs/development/libraries/pdfhummus/default.nix
index 3264469340bb..a6d7ee3cdb16 100644
--- a/pkgs/development/libraries/pdfhummus/default.nix
+++ b/pkgs/development/libraries/pdfhummus/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pdfhummus";
-  version = "4.5.9";
+  version = "4.5.10";
 
   src = fetchFromGitHub {
     owner = "galkahana";
     repo = "PDF-Writer";
     rev = "v${version}";
-    hash = "sha256-2Q49+T1RH0DaQ8u0ypbvFdcPrLoO1G+XpVuYn9/4jRk=";
+    hash = "sha256-dhbb/9+6ftjde+oh665ujA5CvY+Ume0pz/ghrohcaNE=";
   };
 
   nativeBuildInputs = [
