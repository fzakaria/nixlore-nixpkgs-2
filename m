From: "traxys" <quentin+dev@familleboyer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] vimPlugins.nvchad-extensions: remove
Date: Sat, 19 Aug 2023 18:42:02 +0000
Message-ID: <250233.patch.53b7ecb4945e@nixpkgs.nixlore.dev>
In-Reply-To: <250233@nixpkgs.nixlore.dev>
References: <250233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250233/commits/53b7ecb4945e89ce23aa9a230d24f82b31a71a23
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo has been merged in nvchad-ui
---
 pkgs/applications/editors/vim/plugins/deprecated.json  | 4 ++++
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 1 -
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index 473a981c1764..dec498313126 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -19,6 +19,10 @@
         "date": "2022-10-20",
         "new": "neodev-nvim"
     },
+    "nvchad-extensions": {
+      "date": "2023-08-19",
+      "new": "nvchad-ui"
+    },
     "nvim-bufferline-lua": {
         "date": "2021-08-22",
         "new": "bufferline-nvim"
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 60d051b72aca..71a96e3c352a 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -265,7 +265,6 @@ https://github.com/vim-scripts/emodeline/,,
 https://github.com/vim-scripts/errormarker.vim/,,
 https://github.com/sainnhe/everforest/,,
 https://github.com/google/executor.nvim/,HEAD,
-https://github.com/nvchad/extensions/,HEAD,nvchad-extensions
 https://github.com/jinh0/eyeliner.nvim/,HEAD,
 https://github.com/fenetikm/falcon/,,
 https://github.com/brooth/far.vim/,,
