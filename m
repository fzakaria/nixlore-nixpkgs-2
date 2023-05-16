From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.uring:_0.5_=E2=86=92_0.6?=
Date: Tue, 16 May 2023 04:17:31 +0000
Message-ID: <232149.patch.e83d19d54740@nixpkgs.nixlore.dev>
In-Reply-To: <232149@nixpkgs.nixlore.dev>
References: <232149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232149/commits/e83d19d547400edd5d87a55a4b76c2ef65a6c4c0
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ocaml-multicore/ocaml-uring/releases/tag/v0.6
---
 pkgs/development/ocaml-modules/uring/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
index b6cc3e4c9945..0287f5843a4c 100644
--- a/pkgs/development/ocaml-modules/uring/default.nix
+++ b/pkgs/development/ocaml-modules/uring/default.nix
@@ -10,14 +10,14 @@
 
 buildDunePackage rec {
   pname = "uring";
-  version = "0.5";
+  version = "0.6";
 
   minimalOCamlVersion = "4.12";
   duneVersion = "3";
 
   src = fetchurl {
-    url = "https://github.com/ocaml-multicore/ocaml-uring/releases/download/v${version}/${pname}-${version}.tbz";
-    sha256 = "106w7mabqihdhj4csk9jfqag220rwhqdp5lapn0xmw2035scvxvk";
+    url = "https://github.com/ocaml-multicore/ocaml-${pname}/releases/download/v${version}/${pname}-${version}.tbz";
+    sha256 = "ZltD9JnF1lJs0xjWwFXBfWMP8e5XRhCaB2P4iqHFreo=";
   };
 
   propagatedBuildInputs = [
