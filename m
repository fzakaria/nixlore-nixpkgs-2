From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/68] ocamlPackages.index: 1.6.0 -> 1.6.1
Date: Mon, 01 Aug 2022 01:26:24 +0000
Message-ID: <184394.patch.3314b0398ae6@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/3314b0398ae62fe08331e77c5d879bc9aed25743
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/index/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/index/default.nix b/pkgs/development/ocaml-modules/index/default.nix
index 3dc4a9856f93..5149f87b4034 100644
--- a/pkgs/development/ocaml-modules/index/default.nix
+++ b/pkgs/development/ocaml-modules/index/default.nix
@@ -1,16 +1,16 @@
 { lib, fetchurl, buildDunePackage
 , repr, ppx_repr, fmt, logs, mtime, stdlib-shims
-, cmdliner, progress, semaphore-compat, optint
+, cmdliner_1_1, progress, semaphore-compat, optint
 , alcotest, crowbar, re, lru
 }:
 
 buildDunePackage rec {
   pname = "index";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchurl {
     url = "https://github.com/mirage/index/releases/download/${version}/index-${version}.tbz";
-    sha256 = "sha256:150mcsh8vj2hapfnxbjmacanjy4avrv8yk1lyaxmqj3fpmn1y32y";
+    sha256 = "1vkbbqv5w6kc2qry4z3gin2rrxi2da00rlv0vaj3da0nm770vz5c";
   };
 
   minimalOCamlVersion = "4.08";
@@ -20,7 +20,7 @@ buildDunePackage rec {
     stdlib-shims
   ];
   propagatedBuildInputs = [
-    cmdliner
+    cmdliner_1_1
     fmt
     logs
     mtime
