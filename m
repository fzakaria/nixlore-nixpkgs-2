From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] promise_jsoo: remove unnecessary propagated build input
Date: Mon, 09 May 2022 13:47:21 +0000
Message-ID: <172194.patch.e07735c6cedb@nixpkgs.nixlore.dev>
In-Reply-To: <172194@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194/commits/e07735c6cedb5b2ff6084ee1918eb24803b6c622
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/promise_jsoo/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
index 7c7773c0eaad..ccdd38e751c8 100644
--- a/pkgs/development/ocaml-modules/promise_jsoo/default.nix
+++ b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, buildDunePackage, ocaml, js_of_ocaml, ppxlib, js_of_ocaml-ppx, gen_js_api, ojs }:
+{ lib, fetchurl, buildDunePackage, ocaml, js_of_ocaml, ppxlib, js_of_ocaml-ppx, gen_js_api }:
 
 let
   owner = "mnxn";
@@ -20,7 +20,6 @@ buildDunePackage rec {
     js_of_ocaml-ppx
     gen_js_api
   ];
-  propagatedBuildInputs = [ ojs ];
 
   meta = {
     homepage = "https://github.com/${owner}/${pname}";
