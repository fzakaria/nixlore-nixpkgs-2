From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poke: 3.2 -> 3.3
Date: Mon, 21 Aug 2023 07:29:10 +0000
Message-ID: <250505.patch.84ced6f2b0e5@nixpkgs.nixlore.dev>
In-Reply-To: <250505@nixpkgs.nixlore.dev>
References: <250505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250505/commits/84ced6f2b0e5722dad49d1477f4bd282c503156b
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/poke/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
index 4d715d8c7cc4..46b4421d0985 100644
--- a/pkgs/applications/editors/poke/default.nix
+++ b/pkgs/applications/editors/poke/default.nix
@@ -21,11 +21,11 @@ let
   isCross = stdenv.hostPlatform != stdenv.buildPlatform;
 in stdenv.mkDerivation rec {
   pname = "poke";
-  version = "3.2";
+  version = "3.3";
 
   src = fetchurl {
     url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
-    hash = "sha256-dY5VHdU6bM5U7JTY/CH6TWtSon0cJmcgbVmezcdPDZc=";
+    hash = "sha256-AIBFnehQY8g7aJ/8+6NociNoA8EiQtJFpC7nk1lPlW4=";
   };
 
   outputs = [ "out" "dev" "info" "lib" ]
