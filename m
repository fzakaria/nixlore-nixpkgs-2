From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/68] ocamlPackages.lsp: update to cmdliner_1_1
Date: Mon, 01 Aug 2022 01:26:36 +0000
Message-ID: <184394.patch.553971196349@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/55397119634904b2d62c4557edf3f296c413d78e
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix b/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
index 3111d4277c41..97e98075f262 100644
--- a/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
@@ -17,7 +17,7 @@
 , dune_3
 , csexp
 , pp
-, cmdliner
+, cmdliner_1_1
 , ordering
 , ocamlformat-rpc-lib
 }:
@@ -50,7 +50,7 @@ buildDunePackage rec {
         dune-build-info
         dune-rpc
         omd
-        cmdliner
+        cmdliner_1_1
         ocamlformat-rpc-lib
         dyn
         stdune
@@ -65,13 +65,13 @@ buildDunePackage rec {
         dune-build-info
         dune-rpc
         omd
-        cmdliner
+        cmdliner_1_1
         ocamlformat-rpc-lib
         dyn
         stdune
       ]
     else if lib.versionAtLeast version "1.7.0" then
-      [ pp re ppx_yojson_conv_lib octavius dune-build-info omd cmdliner ocamlformat-rpc-lib ]
+      [ pp re ppx_yojson_conv_lib octavius dune-build-info omd cmdliner_1_1 ocamlformat-rpc-lib ]
     else
       [
         cppo
@@ -80,7 +80,7 @@ buildDunePackage rec {
         octavius
         dune-build-info
         omd
-        cmdliner
+        cmdliner_1_1
       ];
 
   propagatedBuildInputs = [
