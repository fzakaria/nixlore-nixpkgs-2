From: "DavidCrompton1192@gmail.com" <DavidCrompton1192@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Correct top-levle
Date: Sat, 26 Nov 2022 06:04:06 +0000
Message-ID: <202981.patch.c5622e7c5c2a@nixpkgs.nixlore.dev>
In-Reply-To: <202981@nixpkgs.nixlore.dev>
References: <202981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202981/commits/c5622e7c5c2ab179d040df0f9432dd742ce3361c
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c93025068e1..15c24d060890 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20128,8 +20128,6 @@ with pkgs;
 
   geographiclib = callPackage ../development/libraries/geographiclib { };
 
-  geogram = callPackage ../development/libraries/geogram { };
-  
   geoip = callPackage ../development/libraries/geoip { };
 
   geoipjava = callPackage ../development/libraries/java/geoipjava { };
@@ -37254,8 +37252,6 @@ with pkgs;
 
   cliquer = callPackage ../development/libraries/science/math/cliquer { };
 
-  coin-utils = callPackage ../development/libraries/science/math/coin-utils { };
-
   ecos = callPackage ../development/libraries/science/math/ecos { };
 
   flintqs = callPackage ../development/libraries/science/math/flintqs { };
