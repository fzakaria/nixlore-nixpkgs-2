From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/games/ecwolf/default.nix
Date: Fri, 27 Jan 2023 00:54:49 +0000
Message-ID: <212871.patch.78ee69df5fcd@nixpkgs.nixlore.dev>
In-Reply-To: <212871@nixpkgs.nixlore.dev>
References: <212871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212871/commits/78ee69df5fcd0c53c334aaf79142c17d35d5a9a0
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ecwolf/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/ecwolf/default.nix b/pkgs/games/ecwolf/default.nix
index 54176bae48d5..40b06d88269b 100644
--- a/pkgs/games/ecwolf/default.nix
+++ b/pkgs/games/ecwolf/default.nix
@@ -66,7 +66,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ sander ];
     platforms = platforms.all;
-
     # On Darwin, the linker fails to find a bunch of symbols.
     broken = stdenv.isDarwin;
   };
