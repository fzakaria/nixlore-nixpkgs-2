From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] promise_jsoo: remove unnecessary attribute
Date: Mon, 09 May 2022 13:47:31 +0000
Message-ID: <172194.patch.2a7df3905c4a@nixpkgs.nixlore.dev>
In-Reply-To: <172194@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194/commits/2a7df3905c4a205673a2bd396da7594a2d0f2513
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/promise_jsoo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
index 083929362219..061f965e0e52 100644
--- a/pkgs/development/ocaml-modules/promise_jsoo/default.nix
+++ b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, buildDunePackage, ocaml, js_of_ocaml, ppxlib, js_of_ocaml-ppx, gen_js_api, ojs }:
+{ lib, fetchurl, buildDunePackage, js_of_ocaml, ppxlib, js_of_ocaml-ppx, gen_js_api, ojs }:
 
 buildDunePackage rec {
   pname = "promise_jsoo";
