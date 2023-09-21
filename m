From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dune_3: 3.10.0 -> 3.11.0~alpha3
Date: Thu, 21 Sep 2023 12:52:05 +0000
Message-ID: <256489.patch.4bd73b900f29@nixpkgs.nixlore.dev>
In-Reply-To: <256489@nixpkgs.nixlore.dev>
References: <256489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256489/commits/4bd73b900f2972fc7766d4f16f7b05c60a111962
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ali Caglayan <alizter@gmail.com>
---
 pkgs/development/tools/ocaml/dune/3.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ocaml/dune/3.nix b/pkgs/development/tools/ocaml/dune/3.nix
index 73795811d514..81e4c17f0f97 100644
--- a/pkgs/development/tools/ocaml/dune/3.nix
+++ b/pkgs/development/tools/ocaml/dune/3.nix
@@ -6,11 +6,11 @@ else
 
 stdenv.mkDerivation rec {
   pname = "dune";
-  version = "3.10.0";
+  version = "3.11.0_alpha3";
 
   src = fetchurl {
-    url = "https://github.com/ocaml/dune/releases/download/${version}/dune-${version}.tbz";
-    hash = "sha256-n/AzhKmKjfeYUsxnTwtHOLqK7BcCm24u61FPiV5xA1U=";
+    url = "https://github.com/ocaml/dune/releases/download/${version}/dune-3.11.0.alpha3.tbz";
+    hash = "sha256-sBQ7tQZLKvvC/pfXYfi15K7D4Rr4LR1Q9gTVHCVjNqg=";
   };
 
   nativeBuildInputs = [ ocaml findlib ];
