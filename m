From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/misc/vim-plugins/overrides.nix
Date: Wed, 26 May 2021 16:04:00 +0000
Message-ID: <124512.patch.2d87e241970f@nixpkgs.nixlore.dev>
In-Reply-To: <124512@nixpkgs.nixlore.dev>
References: <124512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124512/commits/2d87e241970f1cc987b6b8a2f30b99de86f62db3
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index fb36118141ed..8618d2c506f5 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -288,8 +288,8 @@ self: super: {
   });
 
   himalaya-vim = buildVimPluginFrom2Nix {
-    inherit (himalaya) src version;
     pname = "himalaya-vim";
+    inherit (himalaya) src version;
     configurePhase = "cd vim/";
     dependencies = with self; [ himalaya ];
     preFixup = ''
