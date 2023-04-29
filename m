From: "Thomas Bach" <info@thomasbach.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] (mfcl8690cdwcupswrapper): bump 1.4 -> 1.5 and add new maintainer
Date: Sat, 29 Apr 2023 05:49:29 +0000
Message-ID: <228853.patch.8dba1733b47a@nixpkgs.nixlore.dev>
In-Reply-To: <228853@nixpkgs.nixlore.dev>
References: <228853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228853/commits/8dba1733b47adef2a516a11aba7211c2c399d33e
X-GitHub-Login: thomasbach-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/mfcl8690cdwcupswrapper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/cups/drivers/mfcl8690cdwcupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcl8690cdwcupswrapper/default.nix
index dbc6a8fc8e5e..dfd57d0ddbdd 100644
--- a/pkgs/misc/cups/drivers/mfcl8690cdwcupswrapper/default.nix
+++ b/pkgs/misc/cups/drivers/mfcl8690cdwcupswrapper/default.nix
@@ -3,11 +3,11 @@ mfcl8690cdwlpr, perl, lib, stdenv}:
 
 stdenv.mkDerivation rec {
   pname = "mfcl8690cdwcupswrapper";
-  version = "1.4.0-0";
+  version = "1.5.0-0";
 
   src = fetchurl {
     url = "http://download.brother.com/welcome/dlf103250/${pname}-${version}.i386.deb";
-    sha256 = "1bl9r8mmj4vnanwpfjqgq3c9lf2v46wp5k6r2n9iqprf7ldd1kb2";
+    sha256 = "100valq6knz0g75lccn84cl2y3hb0xnpx21nrz62c13rxrdbpwl2";
   };
 
   nativeBuildInputs = [ dpkg makeWrapper ];
@@ -40,6 +40,6 @@ stdenv.mkDerivation rec {
     homepage = "http://www.brother.com/";
     license = lib.licenses.unfree;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.thomasbach-dev ];
   };
 }
