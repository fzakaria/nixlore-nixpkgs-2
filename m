From: "Thibaut Marty" <github@thibautmarty.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins.vim-Grammalecte: init at 2021-07-27
Date: Fri, 17 Dec 2021 14:48:11 +0000
Message-ID: <151095.patch.bb27129dd52d@nixpkgs.nixlore.dev>
In-Reply-To: <151095@nixpkgs.nixlore.dev>
References: <151095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151095/commits/bb27129dd52d459a99b7ef57046ebeac1048694b
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix    | 16 ++++++++++++++--
 pkgs/misc/vim-plugins/vim-plugin-names |  1 +
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index fab5b5319bcf..3919b772634f 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -7199,8 +7199,8 @@ final: prev:
     src = fetchFromGitHub {
       owner = "tomasiser";
       repo = "vim-code-dark";
-      rev = "884ca67c45bcdcef45ce2b9939b377db973171dd";
-      sha256 = "1s369k30k177qla5qcnd1hh4agxyfb1k7yp1kw74nc7kj0swldb9";
+      rev = "64bb3dcb143894c016daaf6bfaa7ebfc60f0150f";
+      sha256 = "10w6gl0dvyqrmpdzvq5rwwqjrmd19q0daz670d2mdvnqcx5mykw3";
     };
     meta.homepage = "https://github.com/tomasiser/vim-code-dark/";
   };
@@ -8093,6 +8093,18 @@ final: prev:
     meta.homepage = "https://github.com/fatih/vim-go/";
   };
 
+  vim-Grammalecte = buildVimPluginFrom2Nix {
+    pname = "vim-Grammalecte";
+    version = "2021-07-27";
+    src = fetchFromGitHub {
+      owner = "dpelle";
+      repo = "vim-Grammalecte";
+      rev = "a0ce51a77e56151f62ddbfd10e7dec46000f2848";
+      sha256 = "0d94k53i1zwvcmc49n1dj6cnka57baqx3bpzyaqn9zswlmbcknrn";
+    };
+    meta.homepage = "https://github.com/dpelle/vim-Grammalecte/";
+  };
+
   vim-grammarous = buildVimPluginFrom2Nix {
     pname = "vim-grammarous";
     version = "2020-11-30";
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 0e04cc4ddd9e..2a0ee5923c66 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -117,6 +117,7 @@ dleonard0/pony-vim-syntax
 dmix/elvish.vim
 doki-theme/doki-theme-vim
 dominikduda/vim_current_word
+dpelle/vim-Grammalecte
 dpelle/vim-LanguageTool
 dracula/vim as dracula-vim
 drewtempelmeyer/palenight.vim
