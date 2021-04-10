From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.vim-autotag: init at 2020-05-21
Date: Sat, 10 Apr 2021 14:44:15 +0000
Message-ID: <119042.patch.8f86521e837b@nixpkgs.nixlore.dev>
In-Reply-To: <119042@nixpkgs.nixlore.dev>
References: <119042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119042/commits/8f86521e837b65224f4c80c6f88df4e187c3d3fc
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 92abea53c9d8..feb3c902e33c 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -5066,6 +5066,18 @@ let
     meta.homepage = "https://github.com/gioele/vim-autoswap/";
   };
 
+  vim-autotag = buildVimPluginFrom2Nix {
+    pname = "vim-autotag";
+    version = "2020-05-21";
+    src = fetchFromGitHub {
+      owner = "craigemery";
+      repo = "vim-autotag";
+      rev = "066ad1b04e2d82347869f536e323605f5eb709a7";
+      sha256 = "1yh4nm56rdr262a154mk1jfdl17if66z6jx2wrqn6fwl4wb18bw3";
+    };
+    meta.homepage = "https://github.com/craigemery/vim-autotag/";
+  };
+
   vim-bazel = buildVimPluginFrom2Nix {
     pname = "vim-bazel";
     version = "2021-01-31";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 82b6543b4188..e9dc7334ced0 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -66,6 +66,7 @@ cloudhead/neovim-fuzzy
 CoatiSoftware/vim-sourcetrail
 cocopon/iceberg.vim
 cohama/lexima.vim
+craigemery/vim-autotag
 crusoexia/vim-monokai
 ctjhoa/spacevim
 ctrlpvim/ctrlp.vim
