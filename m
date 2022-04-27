From: "Antonio Nuno Monteiro" <anmonteiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphql-cohttp: `ocaml-crunch` -> `crunch`
Date: Wed, 27 Apr 2022 20:23:53 +0000
Message-ID: <170664.patch.0835e45f22d5@nixpkgs.nixlore.dev>
In-Reply-To: <170664@nixpkgs.nixlore.dev>
References: <170664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170664/commits/0835e45f22d53d340621d8cfe750077f7fb5f8b5
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/graphql/cohttp.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/graphql/cohttp.nix b/pkgs/development/ocaml-modules/graphql/cohttp.nix
index 09f4757041af..5517ca6327b6 100644
--- a/pkgs/development/ocaml-modules/graphql/cohttp.nix
+++ b/pkgs/development/ocaml-modules/graphql/cohttp.nix
@@ -1,4 +1,4 @@
-{ lib, buildDunePackage, ocaml-crunch
+{ lib, buildDunePackage, crunch
 , astring, cohttp, digestif, graphql, ocplib-endian
 , alcotest, cohttp-lwt-unix, graphql-lwt
 }:
@@ -10,7 +10,7 @@ buildDunePackage rec {
 
   useDune2 = true;
 
-  nativeBuildInputs = [ ocaml-crunch ];
+  nativeBuildInputs = [ crunch ];
   propagatedBuildInputs = [ astring cohttp digestif graphql ocplib-endian ];
 
   checkInputs = lib.optionals doCheck [ alcotest cohttp-lwt-unix graphql-lwt ];
