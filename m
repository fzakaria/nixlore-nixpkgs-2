From: "guochao" <jeffguorg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove trailing space
Date: Mon, 24 Oct 2022 15:25:15 +0000
Message-ID: <197582.patch.df90afb163ff@nixpkgs.nixlore.dev>
In-Reply-To: <197582@nixpkgs.nixlore.dev>
References: <197582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197582/commits/df90afb163ffa93c061a0f309d3a6562adf209da
X-GitHub-Login: jeffguorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/gophernotes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/gophernotes/default.nix b/pkgs/applications/editors/gophernotes/default.nix
index 322be2950a47..f16e5e3fe1c4 100644
--- a/pkgs/applications/editors/gophernotes/default.nix
+++ b/pkgs/applications/editors/gophernotes/default.nix
@@ -16,7 +16,7 @@ buildGoModule rec {
   };
 
   vendorSha256 = "sha256-iIBqx52fD12R+7MSjQNihMYYtZ9vPAdJndOG4YJVhy4=";
-  
+
   # Allow gophernotes to reach go paths when pulling down third party modules
   # or it might fail, complaining that it cannot find GOROOT
   inherit allowGoReference;
