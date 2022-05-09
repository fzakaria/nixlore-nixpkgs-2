From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] promise_jsoo: add ojs as a propagatedBuildInput
Date: Mon, 09 May 2022 13:47:30 +0000
Message-ID: <172194.patch.850bd1cb4aec@nixpkgs.nixlore.dev>
In-Reply-To: <172194@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194/commits/850bd1cb4aecd66dd266a674463e7124bdb96dac
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/promise_jsoo/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
index 496bd69423e2..083929362219 100644
--- a/pkgs/development/ocaml-modules/promise_jsoo/default.nix
+++ b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, buildDunePackage, ocaml, js_of_ocaml, ppxlib, js_of_ocaml-ppx, gen_js_api }:
+{ lib, fetchurl, buildDunePackage, ocaml, js_of_ocaml, ppxlib, js_of_ocaml-ppx, gen_js_api, ojs }:
 
 buildDunePackage rec {
   pname = "promise_jsoo";
@@ -19,6 +19,7 @@ buildDunePackage rec {
 
   propagatedBuildInputs = [
     js_of_ocaml
+    ojs
   ];
 
   meta = {
