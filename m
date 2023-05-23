From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dune_3: 3.7.1 -> 3.8.0
Date: Tue, 23 May 2023 10:00:07 +0000
Message-ID: <233585.patch.794ecc0357a5@nixpkgs.nixlore.dev>
In-Reply-To: <233585@nixpkgs.nixlore.dev>
References: <233585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233585/commits/794ecc0357a582153c62f7bfe7bd4f9d056790d5
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ocaml/dune/compare/None...3.8.0

Changelog: https://github.com/ocaml/dune/raw/3.8.0/CHANGES.md
---
 pkgs/development/tools/ocaml/dune/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/dune/3.nix b/pkgs/development/tools/ocaml/dune/3.nix
index 74e3ce56ec93..d2a787e377ad 100644
--- a/pkgs/development/tools/ocaml/dune/3.nix
+++ b/pkgs/development/tools/ocaml/dune/3.nix
@@ -6,11 +6,11 @@ else
 
 stdenv.mkDerivation rec {
   pname = "dune";
-  version = "3.7.1";
+  version = "3.8.0";
 
   src = fetchurl {
     url = "https://github.com/ocaml/dune/releases/download/${version}/dune-${version}.tbz";
-    sha256 = "sha256-rfw48UwBiKKtgNYUUdAR0nq4g5txdJLXrUL3y5EcVMM=";
+    sha256 = "sha256-9+KXC/q5nHdm/xoF3v9a1/gsskcavKb3JElXIpP19rQ=";
   };
 
   nativeBuildInputs = [ ocaml findlib ];
