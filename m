From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.lsp: add missing input
Date: Wed, 24 May 2023 08:39:25 +0000
Message-ID: <233773.patch.9af725960d3a@nixpkgs.nixlore.dev>
In-Reply-To: <233773@nixpkgs.nixlore.dev>
References: <233773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233773/commits/9af725960d3af9b4cbd2b85ad4ae27ee81027607
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c26ad319b39232a0cd4a2680a7d7e62e43af1a80)
---
 pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix b/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
index b067614f5058..c1a97641f240 100644
--- a/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/lsp.nix
@@ -16,6 +16,7 @@
 , chrome-trace
 , dune_3
 , csexp
+, result
 , pp
 , cmdliner
 , ordering
@@ -101,6 +102,7 @@ buildDunePackage rec {
       jsonrpc
       pp
       ppx_yojson_conv_lib
+      result
       uutf
     ] else [
       csexp
