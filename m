From: "Travis Whitton" <travis@sharpspring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fairymax: enable all platforms
Date: Fri, 19 Feb 2021 22:10:19 +0000
Message-ID: <113728.patch.87f151424f9c@nixpkgs.nixlore.dev>
In-Reply-To: <113728@nixpkgs.nixlore.dev>
References: <113728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113728/commits/87f151424f9c04a38c189da4deaec2af39c56019
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fairymax/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/fairymax/default.nix b/pkgs/games/fairymax/default.nix
index ae6b85d7d677..d74339504514 100644
--- a/pkgs/games/fairymax/default.nix
+++ b/pkgs/games/fairymax/default.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
     '';
     license = lib.licenses.free ;
     maintainers = [lib.maintainers.raskin];
+    platforms = lib.platforms.all;
     homepage = "http://home.hccnet.nl/h.g.muller/dwnldpage.html";
   };
 }
