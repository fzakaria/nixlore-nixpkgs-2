From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/68] ocamlPackages.js_of_caml: Update to cmdliner_1_1
Date: Mon, 01 Aug 2022 01:26:57 +0000
Message-ID: <184394.patch.2cffe4eb70ba@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/2cffe4eb70ba47093b023618da4504b96b0e6636
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix b/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
index 64313112f43b..484ce1f31e7b 100644
--- a/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
+++ b/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
@@ -1,5 +1,5 @@
 { lib, fetchurl, buildDunePackage
-, cmdliner, yojson, ppxlib
+, cmdliner_1_1, yojson, ppxlib
 , menhir, menhirLib
 }:
 
@@ -14,7 +14,7 @@ buildDunePackage rec {
   };
 
   nativeBuildInputs = [ menhir ];
-  buildInputs = [ cmdliner ppxlib ];
+  buildInputs = [ cmdliner_1_1 ppxlib ];
 
   configurePlatforms = [];
   propagatedBuildInputs = [ menhirLib yojson ];
