From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-utils: minor cleanup
Date: Tue, 16 Nov 2021 18:13:16 +0000
Message-ID: <146282.patch.e3c7cfa0f102@nixpkgs.nixlore.dev>
In-Reply-To: <146282@nixpkgs.nixlore.dev>
References: <146282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146282/commits/e3c7cfa0f1025ec7e6c2f51395271d7c38567899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/vim-utils.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
index aa97f6b60985..30206bc90833 100644
--- a/pkgs/misc/vim-plugins/vim-utils.nix
+++ b/pkgs/misc/vim-plugins/vim-utils.nix
@@ -395,9 +395,7 @@ let
 in
 
 rec {
-  inherit vimrcFile;
-  inherit vimrcContent;
-  inherit packDir;
+  inherit vimrcFile vimrcContent packDir;
 
   # shell script with custom name passing [-u vimrc] [-U gvimrc] to vim
   vimWithRC = {
