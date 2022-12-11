From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.nvim-treesitter: update grammars
Date: Sun, 11 Dec 2022 15:14:44 +0000
Message-ID: <205637.patch.6b91d26308f4@nixpkgs.nixlore.dev>
In-Reply-To: <205637@nixpkgs.nixlore.dev>
References: <205637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205637/commits/6b91d26308f47184815f8bc564ac0350e574b457
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/generated.nix        | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index 7cea3b461495..ccdb84504b95 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -238,12 +238,12 @@
   };
   diff = buildGrammar {
     language = "diff";
-    version = "330eb64";
+    version = "1d63cd4";
     source = fetchFromGitHub {
       owner = "the-mikedavis";
       repo = "tree-sitter-diff";
-      rev = "330eb648bbc257b4e91621e82a85372be7dde27a";
-      hash = "sha256-WK6pEUvIu6Xwsy5RuuUyNWLuSKkNkWh5R0hmyksIu8k=";
+      rev = "1d63cd49529ef3153393cf8f620718b274bba715";
+      hash = "sha256-nAU3IFUsxcqgx/2cFoqNJXtJ7v7KRHVrfKYIVQEJCEk=";
     };
     meta.homepage = "https://github.com/the-mikedavis/tree-sitter-diff";
   };
@@ -1016,12 +1016,12 @@
   };
   php = buildGrammar {
     language = "php";
-    version = "b4a8a60";
+    version = "64a2abb";
     source = fetchFromGitHub {
       owner = "tree-sitter";
       repo = "tree-sitter-php";
-      rev = "b4a8a6048d66fcda4e8e4988bd0d9095980e303a";
-      hash = "sha256-Pm0FuY34eMhX4K7pbYpNAY1WYBOO+9cFCx/j992fsg8=";
+      rev = "64a2abb98a0cbf2bce23e4af6c05c78f06068886";
+      hash = "sha256-iAi+Cr7bW4mEbFHba+rv0afhY4v1suPGhsCK4IhcMLo=";
     };
     meta.homepage = "https://github.com/tree-sitter/tree-sitter-php";
   };
