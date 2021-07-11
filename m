From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhcp: was relicensed from ISC to MPL2.0 in 2018
Date: Sun, 11 Jul 2021 20:12:14 +0000
Message-ID: <129965.patch.c8fefce416a6@nixpkgs.nixlore.dev>
In-Reply-To: <129965@nixpkgs.nixlore.dev>
References: <129965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129965/commits/c8fefce416a60927f5d7d54c268a240c793b64c4
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://downloads.isc.org/isc/dhcp/4.4.0/dhcp-4.4.0-RELNOTES
---
 pkgs/tools/networking/dhcp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/dhcp/default.nix b/pkgs/tools/networking/dhcp/default.nix
index 5d71f9641fd9..2a722d17c01f 100644
--- a/pkgs/tools/networking/dhcp/default.nix
+++ b/pkgs/tools/networking/dhcp/default.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
    '';
 
     homepage = "https://www.isc.org/dhcp/";
-    license = licenses.isc;
+    license = licenses.mpl20;
     platforms = platforms.unix;
   };
 }
