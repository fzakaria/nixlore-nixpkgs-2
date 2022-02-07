From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Mon, 07 Feb 2022 09:55:33 +0000
Message-ID: <158454.patch.ca1638cbff99@nixpkgs.nixlore.dev>
In-Reply-To: <158454@nixpkgs.nixlore.dev>
References: <158454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158454/commits/ca1638cbff9990f6720a1bdb82ebc0bb417ca0a0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/batteries/default.nix | 1 -
 pkgs/development/ocaml-modules/benchmark/default.nix | 1 -
 pkgs/development/ocaml-modules/cpdf/default.nix      | 1 -
 3 files changed, 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/batteries/default.nix b/pkgs/development/ocaml-modules/batteries/default.nix
index c5727d4f5e8b..69e8289df2cd 100644
--- a/pkgs/development/ocaml-modules/batteries/default.nix
+++ b/pkgs/development/ocaml-modules/batteries/default.nix
@@ -6,7 +6,6 @@ if !lib.versionAtLeast ocaml.version "4.02"
 then throw "batteries is not available for OCaml ${ocaml.version}"
 else
 
-
 stdenv.mkDerivation rec {
   pname = "ocaml${ocaml.version}-batteries";
   version = "3.4.0";
diff --git a/pkgs/development/ocaml-modules/benchmark/default.nix b/pkgs/development/ocaml-modules/benchmark/default.nix
index 0d988c01a642..3397821319e3 100644
--- a/pkgs/development/ocaml-modules/benchmark/default.nix
+++ b/pkgs/development/ocaml-modules/benchmark/default.nix
@@ -1,6 +1,5 @@
 { stdenv, lib, fetchzip, ocaml, findlib, ocamlbuild, ocaml_pcre }:
 
-
 stdenv.mkDerivation rec {
   pname = "ocaml${ocaml.version}-benchmark";
   version = "1.4";
diff --git a/pkgs/development/ocaml-modules/cpdf/default.nix b/pkgs/development/ocaml-modules/cpdf/default.nix
index 82da4d004945..f19db2b727c5 100644
--- a/pkgs/development/ocaml-modules/cpdf/default.nix
+++ b/pkgs/development/ocaml-modules/cpdf/default.nix
@@ -4,7 +4,6 @@ if !lib.versionAtLeast ocaml.version "4.10"
 then throw "cpdf is not available for OCaml ${ocaml.version}"
 else
 
-
 stdenv.mkDerivation rec {
   pname = "ocaml${ocaml.version}-cpdf";
   version = "2.5";
