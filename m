From: "wpehrc" <76795203+wpehrc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adguardhome: 0.102.0 -> 0.104.3
Date: Sat, 16 Jan 2021 18:48:46 +0000
Message-ID: <109559.patch.ce3eba01d205@nixpkgs.nixlore.dev>
In-Reply-To: <109559@nixpkgs.nixlore.dev>
References: <109559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109559/commits/ce3eba01d2050d447b46a16adf5245ff2b7c1912
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/adguardhome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/adguardhome/default.nix b/pkgs/servers/adguardhome/default.nix
index 58996a6e85ac..b62de105702b 100644
--- a/pkgs/servers/adguardhome/default.nix
+++ b/pkgs/servers/adguardhome/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "adguardhome";
-  version = "0.102.0";
+  version = "0.104.3";
 
   src = fetchurl {
     url = "https://github.com/AdguardTeam/AdGuardHome/releases/download/v${version}/AdGuardHome_linux_amd64.tar.gz";
-    sha256 = "192v3k0q8qdr52a34bf48i8rvm41wgi6an8a4rcsgyq5j8l7v76i";
+    sha256 = "0p660d1nvaigyjc39xq5ar775davcbdgf0dh1z6gl3v4gx1h7bkn";
   };
 
   installPhase = ''
