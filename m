From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/68] ocamlPackages.vchan: update to cmdliner_1_1
Date: Mon, 01 Aug 2022 01:26:47 +0000
Message-ID: <184394.patch.8ca54ec8a8f2@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/8ca54ec8a8f2dfc9720cf29e807778ae46f6b814
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/vchan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/vchan/default.nix b/pkgs/development/ocaml-modules/vchan/default.nix
index e88a86344285..de977ab5eede 100644
--- a/pkgs/development/ocaml-modules/vchan/default.nix
+++ b/pkgs/development/ocaml-modules/vchan/default.nix
@@ -1,7 +1,7 @@
 { lib, buildDunePackage, fetchurl
 , ppx_cstruct, ppx_sexp_conv, ounit
 , lwt, cstruct, io-page, mirage-flow, xenstore, xenstore_transport
-, sexplib, cmdliner
+, sexplib, cmdliner_1_1
 }:
 
 buildDunePackage rec {
@@ -32,7 +32,7 @@ buildDunePackage rec {
 
   doCheck = true;
   checkInputs = [
-    cmdliner
+    cmdliner_1_1
     ounit
   ];
 
