From: "Jules Aguillon" <jules@j3s.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.cmdliner_1_0: Update license
Date: Mon, 25 Apr 2022 17:31:05 +0000
Message-ID: <170297.patch.bcbbbea82e5a@nixpkgs.nixlore.dev>
In-Reply-To: <170297@nixpkgs.nixlore.dev>
References: <170297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170297/commits/bcbbbea82e5a0618f3a11126fea7210bb9af1031
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

License changed on version 1.0.0 from bsd3 to isc.
---
 pkgs/development/ocaml-modules/cmdliner/1_0.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/cmdliner/1_0.nix b/pkgs/development/ocaml-modules/cmdliner/1_0.nix
index ed96b1b61553..718c6b95a069 100644
--- a/pkgs/development/ocaml-modules/cmdliner/1_0.nix
+++ b/pkgs/development/ocaml-modules/cmdliner/1_0.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://erratique.ch/software/cmdliner";
     description = "An OCaml module for the declarative definition of command line interfaces";
-    license = licenses.bsd3;
+    license = licenses.isc;
     inherit (ocaml.meta) platforms;
     maintainers = [ maintainers.vbgl ];
   };
