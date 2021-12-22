From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.Nvim-R: init at 2021-12-04
Date: Wed, 22 Dec 2021 23:19:17 +0000
Message-ID: <151850.patch.eda641b00c46@nixpkgs.nixlore.dev>
In-Reply-To: <151850@nixpkgs.nixlore.dev>
References: <151850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151850/commits/eda641b00c46549bdc0ed983e145eee8e3db8500
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 4060e2928f70..96f744b74be1 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -4510,6 +4510,18 @@ final: prev:
     meta.homepage = "https://github.com/gennaro-tedesco/nvim-peekup/";
   };
 
+  Nvim-R = buildVimPluginFrom2Nix {
+    pname = "Nvim-R";
+    version = "2021-12-04";
+    src = fetchFromGitHub {
+      owner = "jalvesaq";
+      repo = "Nvim-R";
+      rev = "caad94ccedae6d8c47c131cb6b5ce85ae81113c5";
+      sha256 = "1qz1qphdbiiqnbyhqr7lx70q425mf28y7hzyai322mhyrki431s9";
+    };
+    meta.homepage = "https://github.com/jalvesaq/Nvim-R/";
+  };
+
   nvim-scrollview = buildVimPluginFrom2Nix {
     pname = "nvim-scrollview";
     version = "2021-12-16";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 24ac08d76391..ccea2218fbda 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -271,6 +271,7 @@ ivanov/vim-ipython
 jackguo380/vim-lsp-cxx-highlight
 jacoborus/tender.vim
 jakwings/vim-pony
+jalvesaq/Nvim-R
 jamessan/vim-gnupg
 jaredgorski/SpaceCamp
 jasonccox/vim-wayland-clipboard
