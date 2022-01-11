From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] neovim: Add vim-addon-nix to show broken build
Date: Tue, 11 Jan 2022 13:52:33 +0000
Message-ID: <154560.patch.2028ab7665c6@nixpkgs.nixlore.dev>
In-Reply-To: <154560@nixpkgs.nixlore.dev>
References: <154560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154560/commits/2028ab7665c60c9827ca7de1108b97dd3d29b64a
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/editors/neovim/tests.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/tests.nix b/pkgs/applications/editors/neovim/tests.nix
index 1e46a59f563b..6a4d23570366 100644
--- a/pkgs/applications/editors/neovim/tests.nix
+++ b/pkgs/applications/editors/neovim/tests.nix
@@ -151,7 +151,7 @@ rec {
   # plugin is not registered.
   test_nvim_with_remote_plugin = neovim.override {
     extraName = "-pathogen-remote";
-    configure.pathogen.pluginNames = with vimPlugins; [ deoplete-nvim ];
+    configure.pathogen.pluginNames = with vimPlugins; [ deoplete-nvim vim-addon-nix ];
   };
 
   # only neovim makes use of `requiredPlugins`, test this here
