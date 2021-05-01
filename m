From: "Alexei Robyn" <shados@shados.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dante: 1.4.2 -> 1.4.3
Date: Sat, 01 May 2021 01:50:40 +0000
Message-ID: <121346.patch.03af7d6ac409@nixpkgs.nixlore.dev>
In-Reply-To: <121346@nixpkgs.nixlore.dev>
References: <121346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121346/commits/03af7d6ac409418db62e76abdb770b325587423e
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dante/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/dante/default.nix b/pkgs/servers/dante/default.nix
index 99bde454659c..1ed03f0e3d5a 100644
--- a/pkgs/servers/dante/default.nix
+++ b/pkgs/servers/dante/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "dante";
-  version = "1.4.2";
+  version = "1.4.3";
 
   src = fetchurl {
     url = "https://www.inet.no/dante/files/${pname}-${version}.tar.gz";
-    sha256 = "1bfafnm445afrmyxvvcl8ckq0p59yzykmr3y8qvryzrscd85g8ms";
+    sha256 = "0pbahkj43rx7rmv2x40mf5p3g3x9d6i2sz7pzglarf54w5ghd2j1";
   };
 
   buildInputs = [ pam libkrb5 cyrus_sasl miniupnpc ];
