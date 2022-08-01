From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/68] ocamlPackages.ppx_deriving_cmdliner: update to cmdliner_1_1
Date: Mon, 01 Aug 2022 01:26:39 +0000
Message-ID: <184394.patch.0f1da4185000@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/0f1da418500088c37de0b11d8327b3b7109525cf
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ppx_deriving_cmdliner/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
index 412ef9568db2..4adba6a2c621 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
@@ -2,7 +2,7 @@
 , buildDunePackage
 , fetchFromGitHub
 , alcotest
-, cmdliner
+, cmdliner_1_1
 , ppx_deriving
 , ppxlib
 }:
@@ -22,7 +22,7 @@ buildDunePackage rec {
   };
 
   propagatedBuildInputs = [
-    cmdliner
+    cmdliner_1_1
     ppx_deriving
     ppxlib
   ];
