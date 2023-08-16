From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/35] librsvg: 2.55.1 -> 2.55.3
Date: Wed, 16 Aug 2023 18:00:47 +0000
Message-ID: <249583.patch.9c26c053d74c@nixpkgs.nixlore.dev>
In-Reply-To: <249583@nixpkgs.nixlore.dev>
References: <249583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249583/commits/9c26c053d74cd9334128b28fa7342c533ffdadd0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librsvg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index 57ed620fbf8d..0a2fcb34b161 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -32,7 +32,7 @@
 
 stdenv.mkDerivation rec {
   pname = "librsvg";
-  version = "2.55.1";
+  version = "2.55.3";
 
   outputs = [ "out" "dev" ] ++ lib.optionals withIntrospection [
     "devdoc"
@@ -40,13 +40,13 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "a69IqdOlb9E7v7ufH3Z1myQLcKH6Ig/SOEdNZqkm+Yw=";
+    sha256 = "sha256-Yw9DrpFAUGqRg1qR0Uh6C2Hj/fX9vtPS8gU6Z3IIscY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-nRmOB9Jo+mmB0+wXrQvoII4e0ucV7bNCDeuk6CbcPdk=";
+    hash = "sha256-aMSCF2cOPbvl7uyaH4juODcnSiJCoIqHGWJlBbg6IXQ=";
     # TODO: move this to fetchCargoTarball
     dontConfigure = true;
   };
