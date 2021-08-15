From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.plenary-nvim: don't build from luaPackages.plenary-nvim
Date: Sun, 15 Aug 2021 02:14:28 +0000
Message-ID: <134098.patch.4a073142187d@nixpkgs.nixlore.dev>
In-Reply-To: <134098@nixpkgs.nixlore.dev>
References: <134098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134098/commits/4a073142187daf1d7d9e8270360e275a96faabaa
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 60f5fdce6218..52383120c2b9 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -284,7 +284,7 @@ self: super: {
     dependencies = with self; [ plenary-nvim ];
   });
 
-  plenary-nvim = super.toVimPlugin(luaPackages.plenary-nvim);
+  # plenary-nvim = super.toVimPlugin(luaPackages.plenary-nvim);
 
   gruvbox-nvim = super.gruvbox-nvim.overrideAttrs (old: {
     dependencies = with self; [ lush-nvim ];
