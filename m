From: "Narek Asadorian" <narek.asadorian@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.dracula: use the correct name for the package
Date: Thu, 13 Aug 2020 20:58:10 +0000
Message-ID: <95371.patch.f9108bfa9bba@nixpkgs.nixlore.dev>
In-Reply-To: <95371@nixpkgs.nixlore.dev>
References: <95371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95371/commits/f9108bfa9bbab54ee30350f869a427df08e77afb
X-GitHub-Login: nasadorian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Dracula plugin for vim seems to be named `vim` due to the automation script. Updating the name of the package to not clash with `vim` itself, and use the appropriate name. https://github.com/dracula/vim/
---
 pkgs/misc/vim-plugins/generated.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 5d08a807247d..5a9640301c7b 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -3840,8 +3840,8 @@ let
     meta.homepage = "https://github.com/vhda/verilog_systemverilog.vim/";
   };
 
-  vim = buildVimPluginFrom2Nix {
-    pname = "vim";
+  dracula = buildVimPluginFrom2Nix {
+    pname = "dracula";
     version = "2020-07-19";
     src = fetchFromGitHub {
       owner = "dracula";
