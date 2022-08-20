From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ocaml-vdom: add ojs as a buildInput
Date: Sat, 20 Aug 2022 17:45:19 +0000
Message-ID: <187622.patch.938bb60d4906@nixpkgs.nixlore.dev>
In-Reply-To: <187622@nixpkgs.nixlore.dev>
References: <187622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187622/commits/938bb60d490643d3f6a0418e9442f03a7981c7d3
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-vdom/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-vdom/default.nix b/pkgs/development/ocaml-modules/ocaml-vdom/default.nix
index 4d4053135107..373afbdf4bc4 100644
--- a/pkgs/development/ocaml-modules/ocaml-vdom/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-vdom/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, buildDunePackage, js_of_ocaml-compiler , gen_js_api }:
+{ lib, fetchurl, buildDunePackage, js_of_ocaml-compiler , gen_js_api, ojs }:
 
 buildDunePackage rec {
   pname = "ocaml-vdom";
@@ -14,6 +14,7 @@ buildDunePackage rec {
   buildInputs = [
     js_of_ocaml-compiler
     gen_js_api
+    ojs
   ];
 
   meta = {
