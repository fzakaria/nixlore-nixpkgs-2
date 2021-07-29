From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/misc/vim-plugins/overrides.nix
Date: Thu, 29 Jul 2021 18:50:21 +0000
Message-ID: <131987.patch.51e5beafb163@nixpkgs.nixlore.dev>
In-Reply-To: <131987@nixpkgs.nixlore.dev>
References: <131987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131987/commits/51e5beafb163ebad44740cd5e225efd591487bdc
X-GitHub-Login: viniciusmuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 2377ace3fbd2..de1789ca3475 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -434,7 +434,7 @@ self: super: {
   });
 
   onedark-nvim = super.onedark-nvim.overrideAttrs (old: {
-    dependencies = with super; [ lush-nvim ];
+    dependencies = with self; [ lush-nvim ];
   });
 
   onehalf = super.onehalf.overrideAttrs (old: {
