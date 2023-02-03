From: "Tom Wieland" <tom.wieland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vimPlugins.vim-smartbw: init at 2015-12-20
Date: Fri, 03 Feb 2023 15:26:35 +0000
Message-ID: <214379.patch.35a15c9c9a2d@nixpkgs.nixlore.dev>
In-Reply-To: <214379@nixpkgs.nixlore.dev>
References: <214379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214379/commits/35a15c9c9a2d06cc8c4eacf0ba1c807985189bef
X-GitHub-Login: Industrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 1e5d7c5ead3e..e4aac68a024c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -12524,6 +12524,18 @@ final: prev:
     meta.homepage = "https://github.com/t9md/vim-smalls/";
   };
 
+  vim-smartbw = buildVimPluginFrom2Nix {
+    pname = "vim-smartbw";
+    version = "2015-12-20";
+    src = fetchFromGitHub {
+      owner = "Industrial";
+      repo = "vim-smartbw";
+      rev = "8091e5e452f63b10d4c9eacf0cc84cba394148f7";
+      sha256 = "08i8qyqahj2jv44pay7bi2dxajhsrx244i44v53y4iiddps6smxn";
+    };
+    meta.homepage = "https://github.com/Industrial/vim-smartbw/";
+  };
+
   vim-smoothie = buildVimPluginFrom2Nix {
     pname = "vim-smoothie";
     version = "2022-06-10";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 6df9c0a226c1..ddbaf506b8d7 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1051,6 +1051,7 @@ https://github.com/tpope/vim-sleuth/,,
 https://github.com/jpalardy/vim-slime/,,
 https://github.com/mzlogin/vim-smali/,,
 https://github.com/t9md/vim-smalls/,,
+https://github.com/Industrial/vim-smartbw/,HEAD,
 https://github.com/psliwka/vim-smoothie/,,
 https://github.com/bohlender/vim-smt2/,,
 https://github.com/justinmk/vim-sneak/,,
