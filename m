From: "qq" <0qqw0qqw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.nvim-lspfuzzy: init at 2020-12-14
Date: Sat, 20 Feb 2021 12:39:48 +0000
Message-ID: <113773.patch.2f6489afa5cf@nixpkgs.nixlore.dev>
In-Reply-To: <113773@nixpkgs.nixlore.dev>
References: <113773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113773/commits/2f6489afa5cf369c629a18199ad023c58e0a234c
X-GitHub-Login: 0xKDI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 1013d62c54ee..9945cdf8920f 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -3058,6 +3058,18 @@ let
     meta.homepage = "https://github.com/neovim/nvim-lspconfig/";
   };
 
+  nvim-lspfuzzy = buildVimPluginFrom2Nix {
+    pname = "nvim-lspfuzzy";
+    version = "2020-12-14";
+    src = fetchFromGitHub {
+      owner = "ojroques";
+      repo = "nvim-lspfuzzy";
+      rev = "6b5dc735709aa3c67268d1c310b35f65ee86c7ef";
+      sha256 = "0jbx5mac95nnbm1jnzdhkgxidin17lwg9gyvsqn0qcdly4gl4iqk";
+    };
+    meta.homepage = "https://github.com/ojroques/nvim-lspfuzzy/";
+  };
+
   nvim-lsputils = buildVimPluginFrom2Nix {
     pname = "nvim-lsputils";
     version = "2021-02-05";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index c4e1da940ae1..a8b42e9aca4e 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -429,6 +429,7 @@ nvim-treesitter/nvim-treesitter-textobjects
 nvim-treesitter/playground
 ocaml/vim-ocaml
 octol/vim-cpp-enhanced-highlight
+ojroques/nvim-lspfuzzy
 ojroques/vim-oscyank@main
 Olical/aniseed
 Olical/conjure
