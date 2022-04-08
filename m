From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vimPlugins.goimpl-nvim: init at 2021-12-07
Date: Fri, 08 Apr 2022 21:54:17 +0000
Message-ID: <167930.patch.83ca5c37b59e@nixpkgs.nixlore.dev>
In-Reply-To: <167930@nixpkgs.nixlore.dev>
References: <167930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167930/commits/83ca5c37b59e3f688dbb1c81c13ac62d47967d8c
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 939ae2923cac..5c8e898c0299 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -2758,6 +2758,18 @@ final: prev:
     meta.homepage = "https://github.com/ellisonleao/glow.nvim/";
   };
 
+  goimpl-nvim = buildVimPluginFrom2Nix {
+    pname = "goimpl.nvim";
+    version = "2021-12-07";
+    src = fetchFromGitHub {
+      owner = "edolphin-ydf";
+      repo = "goimpl.nvim";
+      rev = "90618773b151c7cc05460c26d87ffa00648f0071";
+      sha256 = "0b765m02n4cjj1xmwl04s4cypg7m4aslqhbms1glqw5m0z4jvpzd";
+    };
+    meta.homepage = "https://github.com/edolphin-ydf/goimpl.nvim/";
+  };
+
   golden-ratio = buildVimPluginFrom2Nix {
     pname = "golden-ratio";
     version = "2020-04-03";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 065063091a5c..b1c6181d3b61 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -230,6 +230,7 @@ https://github.com/lewis6991/gitsigns.nvim/,,
 https://github.com/gregsexton/gitv/,,
 https://github.com/gleam-lang/gleam.vim/,,
 https://github.com/ellisonleao/glow.nvim/,,
+https://github.com/edolphin-ydf/goimpl.nvim/,HEAD,
 https://github.com/roman/golden-ratio/,,
 https://github.com/buoto/gotests-vim/,,
 https://github.com/rmagatti/goto-preview/,,
