From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clash-geoip: set platforms
Date: Wed, 19 Apr 2023 03:00:44 +0000
Message-ID: <226972.patch.695797d5bb3b@nixpkgs.nixlore.dev>
In-Reply-To: <226972@nixpkgs.nixlore.dev>
References: <226972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226972/commits/695797d5bb3bcad6c2b3e31aa449cfd0f3f8eab8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/clash-geoip/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/misc/clash-geoip/default.nix b/pkgs/data/misc/clash-geoip/default.nix
index 8b2cb6beae45..1ee29916ca33 100644
--- a/pkgs/data/misc/clash-geoip/default.nix
+++ b/pkgs/data/misc/clash-geoip/default.nix
@@ -27,5 +27,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://github.com/Dreamacro/maxmind-geoip";
     license = licenses.unfree;
     maintainers = [];
+    platforms = platforms.all;
   };
 }
