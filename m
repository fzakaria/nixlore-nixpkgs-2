From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vimPlugins.completion-tabnine: init at 2020-10-01
Date: Thu, 01 Oct 2020 12:44:33 +0000
Message-ID: <99264.patch.c582905b1407@nixpkgs.nixlore.dev>
In-Reply-To: <99264@nixpkgs.nixlore.dev>
References: <99264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99264/commits/c582905b1407ab3eb22d92fd87157286967467cc
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 24f2750fe68f..4a87dbcc65ab 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -532,6 +532,18 @@ let
     meta.homepage = "https://github.com/nvim-lua/completion-nvim/";
   };
 
+  completion-tabnine = buildVimPluginFrom2Nix {
+    pname = "completion-tabnine";
+    version = "2020-10-01";
+    src = fetchFromGitHub {
+      owner = "aca";
+      repo = "completion-tabnine";
+      rev = "49771bca86f185c8cd1017f28b025addae82fe09";
+      sha256 = "1kc9ck62k7rj09i3bqhz36661z1501z7ns7q6dr4n07nqylcn5kb";
+    };
+    meta.homepage = "https://github.com/aca/completion-tabnine/";
+  };
+
   completion-treesitter = buildVimPluginFrom2Nix {
     pname = "completion-treesitter";
     version = "2020-06-26";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 5ed015253b48..2b1d6337f665 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -1,4 +1,5 @@
 907th/vim-auto-save
+aca/completion-tabnine
 airblade/vim-gitgutter
 airblade/vim-rooter
 ajh17/Spacegray.vim
