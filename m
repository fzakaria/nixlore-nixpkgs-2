From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_variants_conv: 0.14.2 -> 0.15.0
Date: Mon, 21 Mar 2022 02:31:29 +0000
Message-ID: <165047.patch.2de1cc699123@nixpkgs.nixlore.dev>
In-Reply-To: <165047@nixpkgs.nixlore.dev>
References: <165047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165047/commits/2de1cc69912307a601abc8ff1995049fc039ae25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/janestreet/0.14.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.14.nix b/pkgs/development/ocaml-modules/janestreet/0.14.nix
index 2f9aeea1d628..0462e5cf561d 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.14.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.14.nix
@@ -465,7 +465,7 @@ with self;
 
   ppx_fields_conv = janePackage {
     pname = "ppx_fields_conv";
-    version = "0.14.2";
+    version = "0.15.0";
     hash = "1zwirwqry24b48bg7d4yc845hvcirxyymzbw95aaxdcck84d30n8";
     minimumOCamlVersion = "4.04.2";
     meta.description = "Generation of accessor and iteration functions for ocaml records";
@@ -639,7 +639,7 @@ with self;
 
   ppx_typerep_conv = janePackage {
     pname = "ppx_typerep_conv";
-    version = "0.14.2";
+    version = "0.15.0";
     minimumOCamlVersion = "4.04.2";
     hash = "0yk9vkpnwr8labgfncqdi4rfkj88d8mb3cr8m4gdqpi3f2r27hf0";
     meta.description = "Generation of runtime types from type declarations";
@@ -648,9 +648,9 @@ with self;
 
   ppx_variants_conv = janePackage {
     pname = "ppx_variants_conv";
-    version = "0.14.2";
+    version = "0.15.0";
     minimumOCamlVersion = "4.04.2";
-    hash = "1p11fiz4m160hs0xzg4g9rxchp053sz3s3d1lyciqixad1xi47a4";
+    hash = "sha256-ejDKuUhG4NvLSnNSc1pfphs6pU/FVX8BmIYI2xJfALY=";
     meta.description = "Generation of accessor and iteration functions for ocaml variant types";
     propagatedBuildInputs = [ variantslib ppxlib ];
   };
