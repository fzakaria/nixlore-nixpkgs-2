From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dune_3: 3.0.3 -> 3.1.0
Date: Sat, 16 Apr 2022 03:35:25 +0000
Message-ID: <168867.patch.39c7de21f8aa@nixpkgs.nixlore.dev>
In-Reply-To: <168867@nixpkgs.nixlore.dev>
References: <168867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168867/commits/39c7de21f8aa6f46988cf8af19187647e75f932b
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ocaml/dune/releases/tag/3.1.0
---
 pkgs/development/tools/ocaml/dune/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/dune/3.nix b/pkgs/development/tools/ocaml/dune/3.nix
index f6f45944a816..a43c88671f85 100644
--- a/pkgs/development/tools/ocaml/dune/3.nix
+++ b/pkgs/development/tools/ocaml/dune/3.nix
@@ -6,11 +6,11 @@ else
 
 stdenv.mkDerivation rec {
   pname = "dune";
-  version = "3.0.3";
+  version = "3.1.0";
 
   src = fetchurl {
     url = "https://github.com/ocaml/dune/releases/download/${version}/fiber-${version}.tbz";
-    sha256 = "sha256-1QRJmhZY8Nmcrvv/1zhvLjHUbOynMWcVf+RobEHlcy8=";
+    sha256 = "sha256-B31SCwhFxW4Q7FhW18ZuvnofG+pKMCfRgvRLJSlRnYE=";
   };
 
   nativeBuildInputs = [ ocaml findlib ];
