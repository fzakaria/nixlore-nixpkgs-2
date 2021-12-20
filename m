From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vimPlugins.mini-nvim: init at 2021-12-19
Date: Mon, 20 Dec 2021 17:47:38 +0000
Message-ID: <151437.patch.dcb29ac562db@nixpkgs.nixlore.dev>
In-Reply-To: <151437@nixpkgs.nixlore.dev>
References: <151437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151437/commits/dcb29ac562db1d49dcd1f38aed3bae7302e2d627
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 16 ++++++++++++++--
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 099af04589e2..4df517ddb63f 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -3358,6 +3358,18 @@ final: prev:
     meta.homepage = "https://github.com/vim-scripts/mayansmoke/";
   };
 
+  mini-nvim = buildVimPluginFrom2Nix {
+    pname = "mini.nvim";
+    version = "2021-12-19";
+    src = fetchFromGitHub {
+      owner = "echasnovski";
+      repo = "mini.nvim";
+      rev = "5bfb783225d4204db6aeb68311d80f9e80b9ab14";
+      sha256 = "1ryf16zndj4g31zqabwxsw9lyj0n1if8d6h6f6jkpd08j4h51jgw";
+    };
+    meta.homepage = "https://github.com/echasnovski/mini.nvim/";
+  };
+
   minimap-vim = buildVimPluginFrom2Nix {
     pname = "minimap.vim";
     version = "2021-12-20";
@@ -4048,8 +4060,8 @@ final: prev:
     src = fetchFromGitHub {
       owner = "MunifTanjim";
       repo = "nui.nvim";
-      rev = "e4ee72ba93dcb91f2f9ecc3035251a08bf83f67e";
-      sha256 = "1ii961gjpa0ygkxnh16kxwbpnc0wrn4k9m284hiaagrbql148n7a";
+      rev = "c16b09708f7ebf73cb46e876d44b97f153e28248";
+      sha256 = "13q933h9spf7qld1ln4x11r8hlh3j71f5g88b7k5f91csi0vsfb8";
     };
     meta.homepage = "https://github.com/MunifTanjim/nui.nvim/";
   };
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index d0f026f63da0..62e178d05a3d 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -127,6 +127,7 @@ dylanaraps/wal.vim
 eagletmt/ghcmod-vim
 eagletmt/neco-ghc
 easymotion/vim-easymotion
+echasnovski/mini.nvim
 eddiebergman/nvim-treesitter-pyfold
 eddyekofo94/gruvbox-flat.nvim
 EdenEast/nightfox.nvim
