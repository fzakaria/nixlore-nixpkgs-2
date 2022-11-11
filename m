From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faiss: 1.7.2 -> 1.7.3
Date: Fri, 11 Nov 2022 12:29:12 +0000
Message-ID: <200693.patch.a7219f21fe65@nixpkgs.nixlore.dev>
In-Reply-To: <200693@nixpkgs.nixlore.dev>
References: <200693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200693/commits/a7219f21fe656acec82e3025d69897cc5fe44839
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/faiss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index 3e4e227f83e2..8c6f5bade2c0 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -26,7 +26,7 @@
 
 let
   pname = "faiss";
-  version = "1.7.2";
+  version = "1.7.3";
   inherit (cudaPackages) cudatoolkit;
 in
 stdenv.mkDerivation {
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
     owner = "facebookresearch";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-Tklf5AaqJbOs9qtBZVcxXPLAp+K54EViZLSOvEhmswg=";
+    hash = "sha256-QETVgRk4PXzaODeQF1+78To8IiI1Ft1lV8pcBTk1Jhg=";
   };
 
   buildInputs = [
