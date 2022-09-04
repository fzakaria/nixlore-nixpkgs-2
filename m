From: "softsun2" <peyton.okubo13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/32] vimPlugins.cyclist-vim: init at 2020-10-18
Date: Sun, 04 Sep 2022 21:42:55 +0000
Message-ID: <189775.patch.7b7055d1a537@nixpkgs.nixlore.dev>
In-Reply-To: <189775@nixpkgs.nixlore.dev>
References: <189775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189775/commits/7b7055d1a537b7955224cfe4e7ea13cedde55ab6
X-GitHub-Login: Softsun2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 245c64a3708e..6727f3a23802 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1756,6 +1756,18 @@ final: prev:
     meta.homepage = "https://github.com/ctrlpvim/ctrlp.vim/";
   };
 
+  cyclist-vim = buildVimPluginFrom2Nix {
+    pname = "cyclist.vim";
+    version = "2020-10-18";
+    src = fetchFromGitHub {
+      owner = "tjdevries";
+      repo = "cyclist.vim";
+      rev = "d611ea3a21365f90d512dd024874e070e864309e";
+      sha256 = "0f9ypavxp2z5vgi5pgqlq0a8977a4xmvqp6g2iwdmrw3bgddi5qa";
+    };
+    meta.homepage = "https://github.com/tjdevries/cyclist.vim/";
+  };
+
   dart-vim-plugin = buildVimPluginFrom2Nix {
     pname = "dart-vim-plugin";
     version = "2022-05-23";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 631eb6669b53..2202f5bf55f1 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -147,6 +147,7 @@ https://github.com/JazzCore/ctrlp-cmatcher/,,
 https://github.com/FelikZ/ctrlp-py-matcher/,,
 https://github.com/amiorin/ctrlp-z/,,
 https://github.com/ctrlpvim/ctrlp.vim/,,
+https://github.com/tjdevries/cyclist.vim/,HEAD,
 https://github.com/dart-lang/dart-vim-plugin/,,
 https://github.com/glepnir/dashboard-nvim/,,
 https://github.com/kristijanhusak/defx-git/,,
