From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.yaml-sexp: remove useDune2
Date: Mon, 04 Jul 2022 16:22:58 +0000
Message-ID: <180139.patch.f899a30f1a22@nixpkgs.nixlore.dev>
In-Reply-To: <180139@nixpkgs.nixlore.dev>
References: <180139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180139/commits/f899a30f1a22b54c96b12bbf569aeecfcc57a03c
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/yaml/yaml-sexp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/yaml/yaml-sexp.nix b/pkgs/development/ocaml-modules/yaml/yaml-sexp.nix
index 960361458440..d6cab9cf7f2b 100644
--- a/pkgs/development/ocaml-modules/yaml/yaml-sexp.nix
+++ b/pkgs/development/ocaml-modules/yaml/yaml-sexp.nix
@@ -3,7 +3,7 @@
 buildDunePackage rec {
   pname = "yaml-sexp";
 
-  inherit (yaml) version src useDune2;
+  inherit (yaml) version src;
 
   propagatedBuildInputs = [ yaml ppx_sexp_conv sexplib ];
 
