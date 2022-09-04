From: "Softsun2" <Softsun2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/32] vimPlugins: resolve github repository redirects
Date: Sun, 04 Sep 2022 21:42:44 +0000
Message-ID: <189775.patch.04abf899fc7b@nixpkgs.nixlore.dev>
In-Reply-To: <189775@nixpkgs.nixlore.dev>
References: <189775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189775/commits/04abf899fc7baf4b8f4cb3a9ea3c5c3c7b093f65
X-GitHub-Login: Softsun2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/deprecated.json  | 4 ++++
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 3 +--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index b185aa7483d8..fead2ff4c55c 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -1,4 +1,8 @@
 {
+    "TrueZen-nvim": {
+        "date": "2022-09-04",
+        "new": "true-zen-nvim"
+    },
     "compe-tmux": {
         "date": "2021-12-21",
         "new": "cmp-tmux"
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index e3806c71a2f6..ba1389c81f04 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -123,7 +123,6 @@ https://github.com/lilydjwg/colorizer/,,
 https://github.com/wincent/command-t/,,
 https://github.com/numtostr/comment.nvim/,,
 https://github.com/rhysd/committia.vim/,,
-https://github.com/tami5/compe-conjure/,,
 https://github.com/GoldsteinE/compe-latex-symbols/,,
 https://github.com/tzachar/compe-tabnine/,,
 https://github.com/tamago324/compe-zsh/,,
@@ -381,7 +380,7 @@ https://github.com/EdenEast/nightfox.nvim/,,
 https://github.com/zah/nim.vim/,,
 https://github.com/tjdevries/nlua.nvim/,,
 https://github.com/mcchrish/nnn.vim/,,
-https://github.com/arcticicestudio/nord-vim/,master,
+https://github.com/arcticicestudio/nord-vim/,main,
 https://github.com/shaunsingh/nord.nvim/,,
 https://github.com/andersevenrud/nordic.nvim/,,
 https://github.com/jlesquembre/nterm.nvim/,,
