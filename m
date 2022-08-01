From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/68] ocamlPackages.mldoc: update to cmdliner_1_1
Date: Mon, 01 Aug 2022 01:26:35 +0000
Message-ID: <184394.patch.ecc0f54f229a@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/ecc0f54f229a88399d08819430a4f7ae22589158
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mldoc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mldoc/default.nix b/pkgs/development/ocaml-modules/mldoc/default.nix
index 2d184e68a0e7..cee0515c73ac 100644
--- a/pkgs/development/ocaml-modules/mldoc/default.nix
+++ b/pkgs/development/ocaml-modules/mldoc/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , fetchpatch
 , angstrom
-, cmdliner
+, cmdliner_1_1
 , core
 , core_bench
 , js_of_ocaml
@@ -40,7 +40,7 @@ buildDunePackage rec {
   };
 
   buildInputs = [
-    cmdliner
+    cmdliner_1_1
     core
     core_bench
     js_of_ocaml
