From: "Jonas Schievink" <jonasschievink@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Clear maintainer of pc-ble-driver
Date: Wed, 27 Jul 2022 13:42:58 +0000
Message-ID: <183103.patch.3f5cd44f8ab6@nixpkgs.nixlore.dev>
In-Reply-To: <183103@nixpkgs.nixlore.dev>
References: <183103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183103/commits/3f5cd44f8ab6cad9ee3b226c8be1802dae8a4796
X-GitHub-Login: jonas-schievink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pc-ble-driver/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/pc-ble-driver/default.nix b/pkgs/development/libraries/pc-ble-driver/default.nix
index 5f09860cb3a4..0ce791f4d458 100644
--- a/pkgs/development/libraries/pc-ble-driver/default.nix
+++ b/pkgs/development/libraries/pc-ble-driver/default.nix
@@ -35,6 +35,5 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/NordicSemiconductor/pc-ble-driver";
     license = licenses.unfreeRedistributable;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ jschievink ];
   };
 }
