From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpsbabel: remove myself as maintainer
Date: Fri, 11 Dec 2020 23:43:18 +0000
Message-ID: <106693.patch.fed123bbe75f@nixpkgs.nixlore.dev>
In-Reply-To: <106693@nixpkgs.nixlore.dev>
References: <106693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106693/commits/fed123bbe75f03d863f030297b00f7927247d66f
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer use this package and do not have the time to maintain it.
---
 pkgs/applications/misc/gpsbabel/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/gpsbabel/default.nix b/pkgs/applications/misc/gpsbabel/default.nix
index 1915b2dae17d..70862bb61e79 100644
--- a/pkgs/applications/misc/gpsbabel/default.nix
+++ b/pkgs/applications/misc/gpsbabel/default.nix
@@ -71,7 +71,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "http://www.gpsbabel.org/";
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.rycee ];
     platforms = platforms.all;
   };
 }
