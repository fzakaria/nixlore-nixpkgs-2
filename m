From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] promise_jsoo: fix the minimum OCaml version
Date: Mon, 09 May 2022 13:47:22 +0000
Message-ID: <172194.patch.d92aed8e2d76@nixpkgs.nixlore.dev>
In-Reply-To: <172194@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194/commits/d92aed8e2d769907acd152344e231c8b554d5ea7
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

promise_jsoo.opam mandates version 4.08 or higher.
---
 pkgs/development/ocaml-modules/promise_jsoo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
index ccdd38e751c8..a2c49a70b7bf 100644
--- a/pkgs/development/ocaml-modules/promise_jsoo/default.nix
+++ b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
@@ -6,7 +6,7 @@ in
 buildDunePackage rec {
   pname = "promise_jsoo";
   version = "0.3.1";
-  minimumOCamlVersion = "4.02";
+  minimumOCamlVersion = "4.08";
   useDune2 = lib.versionAtLeast ocaml.version "4.08";
 
   src = fetchurl {
