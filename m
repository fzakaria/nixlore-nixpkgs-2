From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins.ccc-nvim: init at 2022-09-25
Date: Mon, 26 Sep 2022 08:23:33 +0000
Message-ID: <193005.patch.fa6852ee6b5d@nixpkgs.nixlore.dev>
In-Reply-To: <193005@nixpkgs.nixlore.dev>
References: <193005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193005/commits/fa6852ee6b5d6fd2515c39c2039a4b518a26a76f
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix  | 12 ++++++++++++
 .../editors/vim/plugins/vim-plugin-names             |  1 +
 2 files changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 9002e5be79ce..c1ad028d4b04 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -976,6 +976,18 @@ final: prev:
     meta.homepage = "https://github.com/tyru/caw.vim/";
   };
 
+  ccc-nvim = buildVimPluginFrom2Nix {
+    pname = "ccc.nvim";
+    version = "2022-09-25";
+    src = fetchFromGitHub {
+      owner = "uga-rosa";
+      repo = "ccc.nvim";
+      rev = "5c1156d231919ad9d2373b92e095e65b36a36e85";
+      sha256 = "1r04yvmhzw95zf261z85bfryxmhjd3ni1kdpbqay34ynjb27248p";
+    };
+    meta.homepage = "https://github.com/uga-rosa/ccc.nvim/";
+  };
+
   changeColorScheme-vim = buildVimPluginFrom2Nix {
     pname = "changeColorScheme.vim";
     version = "2010-10-18";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 4d67bc5bd207..baaeea48ddd7 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -81,6 +81,7 @@ https://github.com/mattn/calendar-vim/,,mattn-calendar-vim
 https://github.com/itchyny/calendar.vim/,,
 https://github.com/bkad/camelcasemotion/,,
 https://github.com/tyru/caw.vim/,,
+https://github.com/uga-rosa/ccc.nvim/,HEAD,
 https://github.com/ms-jpq/chadtree/,,chad
 https://github.com/vim-scripts/changeColorScheme.vim/,,
 https://github.com/sudormrfbin/cheatsheet.nvim/,,
