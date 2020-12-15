From: "jD91mZM2" <me@krake.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.ranger-vim: Use *another* ranger.vim
Date: Tue, 15 Dec 2020 16:39:40 +0000
Message-ID: <106970.patch.9fac85abbe00@nixpkgs.nixlore.dev>
In-Reply-To: <106970@nixpkgs.nixlore.dev>
References: <106970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106970/commits/9fac85abbe002ac18aeb3d93c96197310e081358
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this one is better, personally. CC @cjpbirkbeck who initially
added the current ranger.vim to nixpkgs in #46696. Is this one equal or
better for your purposes too?
---
 pkgs/misc/vim-plugins/generated.nix    | 10 +++++-----
 pkgs/misc/vim-plugins/vim-plugin-names |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index df8b63de713f..53e003eb672c 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -3205,14 +3205,14 @@ let
 
   ranger-vim = buildVimPluginFrom2Nix {
     pname = "ranger-vim";
-    version = "2019-02-08";
+    version = "2019-10-30";
     src = fetchFromGitHub {
-      owner = "rafaqz";
+      owner = "francoiscabrol";
       repo = "ranger.vim";
-      rev = "6def86f4293d170480ce62cc41f15448075d7835";
-      sha256 = "0890rbmdw3p25cww6vsji7xrndcxsisfyv5przahpclk9fc9sxs8";
+      rev = "91e82debdf566dfaf47df3aef0a5fd823cedf41c";
+      sha256 = "0i2d88yyfjv4gn3zn7jzv5pf94vzllvxmnmi3hdjddrhl2xppsza";
     };
-    meta.homepage = "https://github.com/rafaqz/ranger.vim/";
+    meta.homepage = "https://github.com/francoiscabrol/ranger.vim/";
   };
 
   readline-vim = buildVimPluginFrom2Nix {
diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 0a9872a605a1..de342a89e4a3 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -119,6 +119,7 @@ fiatjaf/neuron.vim
 fisadev/vim-isort
 flazz/vim-colorschemes
 floobits/floobits-neovim
+francoiscabrol/ranger.vim
 freitass/todo.txt-vim
 frigoeu/psc-ide-vim
 fruit-in/vim-nong-theme
@@ -433,7 +434,6 @@ qnighy/lalrpop.vim
 qpkorr/vim-bufkill
 Quramy/tsuquyomi
 racer-rust/vim-racer
-rafaqz/ranger.vim
 rafi/awesome-vim-colorschemes
 raghur/fruzzy
 raghur/vim-ghost
