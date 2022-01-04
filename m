From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vimPlugins.litee-symboltree-nvim: init at 2022-01-03
Date: Tue, 04 Jan 2022 10:21:11 +0000
Message-ID: <153460.patch.7b21857353bc@nixpkgs.nixlore.dev>
In-Reply-To: <153460@nixpkgs.nixlore.dev>
References: <153460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153460/commits/7b21857353bc8f4e0b6c6c619a26f0abd77b0702
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index a22b2197aa30..eacff003bcb8 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -3154,6 +3154,18 @@ final: prev:
     meta.homepage = "https://github.com/ldelossa/litee-calltree.nvim/";
   };
 
+  litee-symboltree-nvim = buildVimPluginFrom2Nix {
+    pname = "litee-symboltree.nvim";
+    version = "2022-01-03";
+    src = fetchFromGitHub {
+      owner = "ldelossa";
+      repo = "litee-symboltree.nvim";
+      rev = "1c857aa75a0f011fa62cfc8ccd11a3d4e14fc552";
+      sha256 = "19xl6yfnyc30mgqqg15mfawj1cw78h59amb32r7zhwxsh1p4qvsg";
+    };
+    meta.homepage = "https://github.com/ldelossa/litee-symboltree.nvim/";
+  };
+
   litee-nvim = buildVimPluginFrom2Nix {
     pname = "litee.nvim";
     version = "2022-01-03";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 590b2988c4ee..64f7af43132b 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -388,6 +388,7 @@ lambdalisue/vim-manpager
 lambdalisue/vim-pager
 latex-box-team/latex-box
 ldelossa/litee-calltree.nvim
+ldelossa/litee-symboltree.nvim
 ldelossa/litee.nvim
 leafgarland/typescript-vim
 leanprover/lean.vim
