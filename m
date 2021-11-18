From: "jfchevrette" <jfchevrette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.onebuddy: init at 2021-04-01
Date: Thu, 18 Nov 2021 00:18:25 +0000
Message-ID: <146450.patch.e02165b6d39f@nixpkgs.nixlore.dev>
In-Reply-To: <146450@nixpkgs.nixlore.dev>
References: <146450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146450/commits/e02165b6d39f1583b624f3379c30dc4917db32b3
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index da1020fd529c..2c581ce197d7 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -4678,6 +4678,18 @@ final: prev:
     meta.homepage = "https://github.com/Th3Whit3Wolf/one-nvim/";
   };
 
+  onebuddy = buildVimPluginFrom2Nix {
+    pname = "onebuddy";
+    version = "2021-04-01";
+    src = fetchFromGitHub {
+      owner = "Th3Whit3Wolf";
+      repo = "onebuddy";
+      rev = "7e16006e7dde15e3cb72889f736c49409db6ff42";
+      sha256 = "1vfd7bv43q5g0q5ygv00yjfwa637zpy4lby6ilcg6hdpyqx6avid";
+    };
+    meta.homepage = "https://github.com/Th3Whit3Wolf/onebuddy/";
+  };
+
   onedark-vim = buildVimPluginFrom2Nix {
     pname = "onedark.vim";
     version = "2021-10-15";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 1e08534ec619..56e5448cc80b 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -749,6 +749,7 @@ terryma/vim-expand-region
 terryma/vim-multiple-cursors
 tex/vimpreviewpandoc
 Th3Whit3Wolf/one-nvim@main
+Th3Whit3Wolf/onebuddy@main
 theHamsta/nvim-dap-virtual-text
 ThePrimeagen/git-worktree.nvim
 ThePrimeagen/harpoon
