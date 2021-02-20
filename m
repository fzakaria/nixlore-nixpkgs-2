From: "qq" <0qqw0qqw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.indent-guides-nvim: init at 2021-02-20
Date: Sat, 20 Feb 2021 12:39:49 +0000
Message-ID: <113773.patch.5edc7229a838@nixpkgs.nixlore.dev>
In-Reply-To: <113773@nixpkgs.nixlore.dev>
References: <113773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113773/commits/5edc7229a8380bd047d3e33f9a6d729a0b5bdc55
X-GitHub-Login: 0xKDI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 9945cdf8920f..429d07b9dd77 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -1869,6 +1869,18 @@ let
     meta.homepage = "https://github.com/lukas-reineke/indent-blankline.nvim/";
   };
 
+  indent-guides-nvim = buildVimPluginFrom2Nix {
+    pname = "indent-guides-nvim";
+    version = "2021-02-20";
+    src = fetchFromGitHub {
+      owner = "glepnir";
+      repo = "indent-guides.nvim";
+      rev = "4462f3d171de59ce4bbda1fefdda31d76057e096";
+      sha256 = "01zzc445sl1sznliggszsdg1bi4i10s0qnjqp9hmxz3p6a1wd8c6";
+    };
+    meta.homepage = "https://github.com/glepnir/indent-guides.nvim/";
+  };
+
   indentLine = buildVimPluginFrom2Nix {
     pname = "indentLine";
     version = "2021-01-28";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index a8b42e9aca4e..f181e9e31c89 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -135,6 +135,7 @@ gfanto/fzf-lsp.nvim@main
 gibiansky/vim-textobj-haskell
 gioele/vim-autoswap
 glepnir/galaxyline.nvim@main
+glepnir/indent-guides.nvim
 glepnir/lspsaga.nvim@main
 glepnir/oceanic-material
 glepnir/zephyr-nvim@main
