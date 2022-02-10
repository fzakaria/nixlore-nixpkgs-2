From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.indent-detector-vim: init at 2015-07-06
Date: Thu, 10 Feb 2022 03:45:17 +0000
Message-ID: <158880.patch.0e8fd98f99a8@nixpkgs.nixlore.dev>
In-Reply-To: <158880@nixpkgs.nixlore.dev>
References: <158880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158880/commits/0e8fd98f99a8986d701f695d95cd4213e6fb9caa
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index afb2b2f7e902..c04241cf6bf0 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -2733,6 +2733,18 @@ final: prev:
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
index 91979fd08665..2eb2f11d28b1 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -429,6 +429,7 @@ lukas-reineke/cmp-under-comparator
 lukas-reineke/indent-blankline.nvim
 lukaszkorecki/workflowish
 lumiliet/vim-twig
+luochen1990/indent-detector.vim
 luochen1990/rainbow
 luukvbaal/stabilize.nvim
 lyokha/vim-xkbswitch
