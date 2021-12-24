From: "Jan van den Berg" <koozz@linux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.vim-rego: init at 2020-05-04
Date: Fri, 24 Dec 2021 07:36:03 +0000
Message-ID: <151979.patch.874ce69118e6@nixpkgs.nixlore.dev>
In-Reply-To: <151979@nixpkgs.nixlore.dev>
References: <151979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151979/commits/874ce69118e63e2ff45c12f2d892bdd1e6860db8
X-GitHub-Login: koozz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 12 ++++++++++++
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 7f4bfb6aa078..bfdb2c65950b 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -9812,6 +9812,18 @@ final: prev:
     meta.homepage = "https://github.com/jordwalke/vim-reasonml/";
   };
 
+  vim-rego = buildVimPluginFrom2Nix {
+    pname = "vim-rego";
+    version = "2020-05-04";
+    src = fetchFromGitHub {
+      owner = "tsandall";
+      repo = "vim-rego";
+      rev = "c383f053acee421a1bd01b2351df52ab09d2323f";
+      sha256 = "0idr4fw9fj9fqlz43dbgz17r06k4w497f5dx7f07ch1qcr67384v";
+    };
+    meta.homepage = "https://github.com/tsandall/vim-rego/";
+  };
+
   vim-repeat = buildVimPluginFrom2Nix {
     pname = "vim-repeat";
     version = "2021-01-25";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 24ac08d76391..0bccd9431a9a 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -829,6 +829,7 @@ travitch/hasksyn
 tremor-rs/tremor-vim
 triglav/vim-visual-increment
 troydm/zoomwintab.vim
+tsandall/vim-rego
 turbio/bracey.vim
 tversteeg/registers.nvim
 tweekmonster/wstrip.vim
