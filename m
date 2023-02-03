From: "Tom Wieland" <tom.wieland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vimPlugins.vim-smartbd: init at 2015-12-20
Date: Fri, 03 Feb 2023 15:26:36 +0000
Message-ID: <214379.patch.5c91a46cc09c@nixpkgs.nixlore.dev>
In-Reply-To: <214379@nixpkgs.nixlore.dev>
References: <214379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214379/commits/5c91a46cc09c919061ffc6b7123123b871d86acd
X-GitHub-Login: Industrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e4aac68a024c..6c97e9ad356c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -12524,6 +12524,18 @@ final: prev:
     meta.homepage = "https://github.com/t9md/vim-smalls/";
   };
 
+  vim-smartbd = buildVimPluginFrom2Nix {
+    pname = "vim-smartbd";
+    version = "2015-12-20";
+    src = fetchFromGitHub {
+      owner = "Industrial";
+      repo = "vim-smartbd";
+      rev = "62c267401f634d4f8f65933c812469610ba505ea";
+      sha256 = "0a4ls93bgy5r7ar3r60zgdn2jzdkk10wrws14lw2xl8yg65rc0mg";
+    };
+    meta.homepage = "https://github.com/Industrial/vim-smartbd/";
+  };
+
   vim-smartbw = buildVimPluginFrom2Nix {
     pname = "vim-smartbw";
     version = "2015-12-20";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index ddbaf506b8d7..c74a2f76d4e1 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1051,6 +1051,7 @@ https://github.com/tpope/vim-sleuth/,,
 https://github.com/jpalardy/vim-slime/,,
 https://github.com/mzlogin/vim-smali/,,
 https://github.com/t9md/vim-smalls/,,
+https://github.com/Industrial/vim-smartbd/,HEAD,
 https://github.com/Industrial/vim-smartbw/,HEAD,
 https://github.com/psliwka/vim-smoothie/,,
 https://github.com/bohlender/vim-smt2/,,
