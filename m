From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.indent-detector-vim: init at 2015-07-06
Date: Mon, 07 Feb 2022 17:25:35 +0000
Message-ID: <158492.patch.ddef94a80cdd@nixpkgs.nixlore.dev>
In-Reply-To: <158492@nixpkgs.nixlore.dev>
References: <158492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158492/commits/ddef94a80cddeef1d15e12af8945b67a4516a95c
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 210aa3e817cb..4509540b2379 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -2745,6 +2745,18 @@ final: prev:
     meta.homepage = "https://github.com/lukas-reineke/indent-blankline.nvim/";
   };
 
+  indent-detector-vim = buildVimPluginFrom2Nix {
+    pname = "indent-detector.vim";
+    version = "2015-07-06";
+    src = fetchFromGitHub {
+      owner = "luochen1990";
+      repo = "indent-detector.vim";
+      rev = "a0a66b836cef8f89b8f36b33881fa22d7b9a5816";
+      sha256 = "1l455myr9p621liqd1iyv850ksbrzc7vagn9nq5n0v9i87albmhp";
+    };
+    meta.homepage = "https://github.com/luochen1990/indent-detector.vim/";
+  };
+
   indentLine = buildVimPluginFrom2Nix {
     pname = "indentLine";
     version = "2021-01-28";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 159fcb565607..55a0f553cd9f 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -432,6 +432,7 @@ lukas-reineke/cmp-under-comparator
 lukas-reineke/indent-blankline.nvim
 lukaszkorecki/workflowish
 lumiliet/vim-twig
+luochen1990/indent-detector.vim
 luochen1990/rainbow
 luukvbaal/stabilize.nvim
 lyokha/vim-xkbswitch
