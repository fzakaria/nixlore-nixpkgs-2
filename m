From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.feline-nvim: update repo owner
Date: Sat, 29 Apr 2023 10:58:01 +0000
Message-ID: <228895.patch.871c8e661c61@nixpkgs.nixlore.dev>
In-Reply-To: <228895@nixpkgs.nixlore.dev>
References: <228895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228895/commits/871c8e661c615fbd6fbb3d81405c4002bf652f56
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

feline-nvim has been archived, development continues at
https://github.com/freddiehaddad/feline.nvim

For more info see
https://www.reddit.com/r/neovim/comments/116av04/felinenvim_is_archived_you_can_blame_reddit_for/
---
 pkgs/applications/editors/vim/plugins/generated.nix    | 10 +++++-----
 pkgs/applications/editors/vim/plugins/vim-plugin-names |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index a9d5549cac82..e74c97d1c5f0 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -2975,14 +2975,14 @@ final: prev:
 
   feline-nvim = buildVimPluginFrom2Nix {
     pname = "feline.nvim";
-    version = "2022-12-22";
+    version = "2023-03-29";
     src = fetchFromGitHub {
-      owner = "famiu";
+      owner = "freddiehaddad";
       repo = "feline.nvim";
-      rev = "d48b6f92c6ccdd6654c956f437be49ea160b5b0c";
-      sha256 = "1d3sj499mj63djy2bjp7yx5qyrzsq8gphzy3wl9fnfnni1bzwg4g";
+      rev = "a02bcdde649cdfca0e25d2dd693ba140233b5c3e";
+      sha256 = "0s646hd3pbzv5i8vpsk019hwgyqnrd3qhm6lzilqlydrz3yx3b87";
     };
-    meta.homepage = "https://github.com/famiu/feline.nvim/";
+    meta.homepage = "https://github.com/freddiehaddad/feline.nvim/";
   };
 
   fennel-vim = buildVimPluginFrom2Nix {
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 272e3d087beb..c93095642419 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -248,7 +248,7 @@ https://github.com/fenetikm/falcon/,,
 https://github.com/brooth/far.vim/,,
 https://github.com/konfekt/fastfold/,,
 https://github.com/lilydjwg/fcitx.vim/,fcitx5,
-https://github.com/feline-nvim/feline.nvim/,,
+https://github.com/freddiehaddad/feline.nvim/,,
 https://github.com/bakpakin/fennel.vim/,,
 https://github.com/lambdalisue/fern.vim/,,
 https://github.com/wincent/ferret/,,
