From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.astring: 0.8.3 -> 0.8.4
Date: Wed, 29 Jul 2020 05:54:24 +0000
Message-ID: <94150.patch.c90982426009@nixpkgs.nixlore.dev>
In-Reply-To: <94150@nixpkgs.nixlore.dev>
References: <94150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94150/commits/c9098242600974f9330c5435a97b060595b378dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/astring/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/astring/default.nix b/pkgs/development/ocaml-modules/astring/default.nix
index b63601608919..39a686c54501 100644
--- a/pkgs/development/ocaml-modules/astring/default.nix
+++ b/pkgs/development/ocaml-modules/astring/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, ocaml, findlib, ocamlbuild, topkg }:
 
 stdenv.mkDerivation rec {
-  version = "0.8.3";
+  version = "0.8.4";
   name = "ocaml${ocaml.version}-astring-${version}";
 
   src = fetchurl {
     url = "https://erratique.ch/software/astring/releases/astring-${version}.tbz";
-    sha256 = "0ixjwc3plrljvj24za3l9gy0w30lsbggp8yh02lwrzw61ls4cri0";
+    sha256 = "0d46vj8fwlnfyd4qclfxf95gqa90anc9n889zr7f2vz2jpqp1xw0";
   };
 
   buildInputs = [ ocaml findlib ocamlbuild topkg ];
