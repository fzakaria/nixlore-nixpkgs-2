From: "softsun2" <peyton.okubo13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/32] vimPlugins.aquarium-vim: init at 2022-06-22
Date: Sun, 04 Sep 2022 21:42:48 +0000
Message-ID: <189775.patch.a4d4f47884d3@nixpkgs.nixlore.dev>
In-Reply-To: <189775@nixpkgs.nixlore.dev>
References: <189775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189775/commits/a4d4f47884d3fb59082d79f56b1f2b2d014c419b
X-GitHub-Login: Softsun2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 30a40491065f..e082d1f55500 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -580,6 +580,18 @@ final: prev:
     meta.homepage = "https://github.com/ckarnell/antonys-macro-repeater/";
   };
 
+  aquarium-vim = buildVimPluginFrom2Nix {
+    pname = "aquarium-vim";
+    version = "2022-06-22";
+    src = fetchFromGitHub {
+      owner = "FrenzyExists";
+      repo = "aquarium-vim";
+      rev = "1f9417b11146580b47f2ecae26b9f3a75bf5e526";
+      sha256 = "1jihpz43gyp52g7i63wlg5k03sgjcrqr241iks0q2q3c73n2jjgf";
+    };
+    meta.homepage = "https://github.com/FrenzyExists/aquarium-vim/";
+  };
+
   arcanist-vim = buildVimPluginFrom2Nix {
     pname = "arcanist.vim";
     version = "2016-05-27";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 18fdde207c04..a3e5f6d99c70 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -47,6 +47,7 @@ https://github.com/vim-scripts/align/,,
 https://github.com/Olical/aniseed/,,
 https://github.com/pearofducks/ansible-vim/,,
 https://github.com/ckarnell/antonys-macro-repeater/,,
+https://github.com/FrenzyExists/aquarium-vim/,HEAD,
 https://github.com/solarnz/arcanist.vim/,,
 https://github.com/vim-scripts/argtextobj.vim/,,
 https://github.com/prabirshrestha/async.vim/,,
