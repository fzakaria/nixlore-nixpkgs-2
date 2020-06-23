From: "Sebastien Bariteau" <bariteau@tehama.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adguardhome: 0.101.0 -> 0.102.0
Date: Tue, 23 Jun 2020 14:48:32 +0000
Message-ID: <91360.patch.44de48a59c06@nixpkgs.nixlore.dev>
In-Reply-To: <91360@nixpkgs.nixlore.dev>
References: <91360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91360/commits/44de48a59c0676ddc9c5ef139b94cefc24c22d71
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/adguardhome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/adguardhome/default.nix b/pkgs/servers/adguardhome/default.nix
index 54000a81b67d..27a1d55a6c14 100644
--- a/pkgs/servers/adguardhome/default.nix
+++ b/pkgs/servers/adguardhome/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "adguardhome";
-  version = "0.101.0";
+  version = "0.102.0";
 
   src = fetchurl {
     url = "https://github.com/AdguardTeam/AdGuardHome/releases/download/v${version}/AdGuardHome_linux_amd64.tar.gz";
-    sha256 = "17k37hh04zhy5csl0p9g4hybfc403i38n754in1xrkzxi81r8dh5";
+    sha256 = "192v3k0q8qdr52a34bf48i8rvm41wgi6an8a4rcsgyq5j8l7v76i";
   };
 
   installPhase = ''
