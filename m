From: "Collin Diekvoss" <Collin@Diekvoss.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-treesitter: tree-sitter-smali: init at v0.0.2
Date: Thu, 23 Feb 2023 01:55:33 +0000
Message-ID: <217788.patch.4cb363146cc5@nixpkgs.nixlore.dev>
In-Reply-To: <217788@nixpkgs.nixlore.dev>
References: <217788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217788/commits/4cb363146cc5d004ab5c7bb6c3235ec19aa4ac55
X-GitHub-Login: ToyVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repository got messed up, old hash unavailable, unknown previous version
---
 .../editors/vim/plugins/nvim-treesitter/generated.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 7c9630754e60..88bd49bf9775 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -1401,12 +1401,12 @@
   };
   smali = buildGrammar {
     language = "smali";
-    version = "d7f535e";
+    version = "e7da914";
     src = fetchFromGitHub {
       owner = "amaanq";
       repo = "tree-sitter-smali";
-      rev = "d7f535e176c928d33b0e202dd808ac247cacf2ff";
-      hash = "sha256-wSUHzQdpWtIXuqfFvqMNJPQjvdRZ29PBcwtMnyKwRR4=";
+      rev = "e7da91418fb1d88270688c7cbe72a25be4d66039";
+      hash = "sha256-EzoLWaxgWqHyVeuFVnIUau3XLkYhz4h8H8SVBLzYiUg=";
     };
     meta.homepage = "https://github.com/amaanq/tree-sitter-smali";
   };
