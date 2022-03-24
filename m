From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/46] ocamlPackages.mirage-block-unix: 2.12.1 -> 2.14.0
Date: Thu, 24 Mar 2022 17:37:36 +0000
Message-ID: <165661.patch.6b1d2203d2f8@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/6b1d2203d2f8a206718c19d12280c0005b1ad7a6
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/mirage-block-unix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mirage-block-unix/default.nix b/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
index 2ff51ecf1fb2..8d8cbcba636b 100644
--- a/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
@@ -3,14 +3,14 @@
 
 buildDunePackage rec {
   pname = "mirage-block-unix";
-  version = "2.12.1";
+  version = "2.14.0";
 
   useDune2 = true;
 
   src = fetchurl {
     url =
-      "https://github.com/mirage/mirage-block-unix/releases/download/v${version}/mirage-block-unix-v${version}.tbz";
-    sha256 = "4fc0ccea3c06c654e149c0f0e1c2a6f19be4e3fe1afd293c6a0dba1b56b3b8c4";
+      "https://github.com/mirage/mirage-block-unix/releases/download/v${version}/mirage-block-unix-${version}.tbz";
+    sha256 = "sha256-wyG5JGIeMGxx3XtbIl9ZrQ04nm9aPSvXf6CNdt9yPbU=";
   };
 
   minimumOCamlVersion = "4.06";
