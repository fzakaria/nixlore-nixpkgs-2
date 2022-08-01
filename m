From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/68] ocamlPackages.data-encoding: 0.4.0 -> 0.5.3
Date: Mon, 01 Aug 2022 01:26:55 +0000
Message-ID: <184394.patch.d4c96363c4d1@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/d4c96363c4d1213ff7c10215c234a093996c050b
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/data-encoding/default.nix            | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/data-encoding/default.nix b/pkgs/development/ocaml-modules/data-encoding/default.nix
index f7036d38d388..68f1322a4fa7 100644
--- a/pkgs/development/ocaml-modules/data-encoding/default.nix
+++ b/pkgs/development/ocaml-modules/data-encoding/default.nix
@@ -3,31 +3,35 @@
 , buildDunePackage
 , ezjsonm
 , zarith
+, zarith_stubs_js
 , hex
 , json-data-encoding
 , json-data-encoding-bson
+, either
 , alcotest
 , crowbar
 }:
 
 buildDunePackage {
   pname = "data-encoding";
-  version = "0.4.0";
+  version = "0.5.3";
 
   src = fetchFromGitLab {
     owner = "nomadic-labs";
     repo = "data-encoding";
-    rev = "v0.4";
-    sha256 = "1f88l9azpfk730hps5v6zlg4yyyyhj1gl27qy3cbbkzjc82d2rhx";
+    rev = "v0.5.3";
+    sha256 = "0626pvwjbhfk6iiyqdk88c8a3x1sdlr4c3blj4zzbvki3s76khqw";
   };
   useDune2 = true;
 
   propagatedBuildInputs = [
     ezjsonm
     zarith
+    zarith_stubs_js
     hex
     json-data-encoding
     json-data-encoding-bson
+    either
   ];
 
   checkInputs = [
