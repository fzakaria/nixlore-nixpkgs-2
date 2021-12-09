From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.re: 1.9.0 -> 1.10.3
Date: Thu, 09 Dec 2021 03:05:48 +0000
Message-ID: <149768.patch.800bc36ec821@nixpkgs.nixlore.dev>
In-Reply-To: <149768@nixpkgs.nixlore.dev>
References: <149768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149768/commits/800bc36ec821ee072a171f0e129ecf719d22fcee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/re/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/re/default.nix b/pkgs/development/ocaml-modules/re/default.nix
index 4734d4a9bf52..bd1e37897e6e 100644
--- a/pkgs/development/ocaml-modules/re/default.nix
+++ b/pkgs/development/ocaml-modules/re/default.nix
@@ -2,7 +2,7 @@
 
 buildDunePackage rec {
   pname = "re";
-  version = "1.9.0";
+  version = "1.10.3";
 
   minimumOCamlVersion = "4.02";
 
@@ -10,7 +10,7 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/ocaml/ocaml-re/releases/download/${version}/re-${version}.tbz";
-    sha256 = "1gas4ky49zgxph3870nffzkr6y41kkpqp4nj38pz1gh49zcf12aj";
+    sha256 = "sha256-hGVGln8/4xdlk13UCmRgqUJDN+zOexJyf8uklIB5Drs=";
   };
 
   buildInputs = lib.optional doCheck ounit;
