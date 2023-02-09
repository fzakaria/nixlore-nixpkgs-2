From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simutrans: remove phile314 as maintainer
Date: Thu, 09 Feb 2023 21:20:10 +0000
Message-ID: <215574.patch.5cb3cdf6d49c@nixpkgs.nixlore.dev>
In-Reply-To: <215574@nixpkgs.nixlore.dev>
References: <215574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215574/commits/5cb3cdf6d49c13ad2e76ebbdda7a9564f43fddec
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/simutrans/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/simutrans/default.nix b/pkgs/games/simutrans/default.nix
index 1f051242ad90..cc8b864c1f3e 100644
--- a/pkgs/games/simutrans/default.nix
+++ b/pkgs/games/simutrans/default.nix
@@ -163,7 +163,7 @@ let
 
       homepage = "http://www.simutrans.com/";
       license = with licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ phile314 ];
+      maintainers = with maintainers; [ ];
       platforms = with platforms; linux; # TODO: ++ darwin;
     };
   };
