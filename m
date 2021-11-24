From: "Paul Baecher" <pbaecher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/games/gotypist/default.nix
Date: Wed, 24 Nov 2021 20:42:15 +0000
Message-ID: <147295.patch.e7e415fee696@nixpkgs.nixlore.dev>
In-Reply-To: <147295@nixpkgs.nixlore.dev>
References: <147295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147295/commits/e7e415fee6968f58ab54c40dacbac1b1350029d4
X-GitHub-Login: pb-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/games/gotypist/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/gotypist/default.nix b/pkgs/games/gotypist/default.nix
index 23c47033f9c9..00fc30718182 100644
--- a/pkgs/games/gotypist/default.nix
+++ b/pkgs/games/gotypist/default.nix
@@ -22,6 +22,5 @@ buildGoModule rec {
     homepage = "https://github.com/pb-/gotypist";
     license = licenses.mit;
     maintainers = [ "Paul Baecher" ];
-    platforms = platforms.unix;
   };
 }
