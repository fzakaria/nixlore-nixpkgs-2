From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dune_3: 3.8.2 -> 3.9.0
Date: Mon, 26 Jun 2023 13:29:15 +0000
Message-ID: <239931.patch.375d965dac08@nixpkgs.nixlore.dev>
In-Reply-To: <239931@nixpkgs.nixlore.dev>
References: <239931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239931/commits/375d965dac08a587ae2fd053feb20f233a51eebf
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ali Caglayan <alizter@gmail.com>
---
 pkgs/development/tools/ocaml/dune/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/dune/3.nix b/pkgs/development/tools/ocaml/dune/3.nix
index d0149f356aa7..1fe1383203f0 100644
--- a/pkgs/development/tools/ocaml/dune/3.nix
+++ b/pkgs/development/tools/ocaml/dune/3.nix
@@ -6,11 +6,11 @@ else
 
 stdenv.mkDerivation rec {
   pname = "dune";
-  version = "3.8.2";
+  version = "3.9.0";
 
   src = fetchurl {
     url = "https://github.com/ocaml/dune/releases/download/${version}/dune-${version}.tbz";
-    sha256 = "sha256-Wm7HkBKGFra0ZhZCf6nI8roNbvWkBb+P28b4LcDZNf0=";
+    hash = "sha256-xIJaneRUrt9FDC2yWsNTAz4x0yap0bS3os1yYGOb1UQ=";
   };
 
   nativeBuildInputs = [ ocaml findlib ];
