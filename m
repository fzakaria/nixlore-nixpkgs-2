From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bochs: move libtool to nativeBuildInputs
Date: Sat, 07 Aug 2021 01:13:29 +0000
Message-ID: <132952.patch.5a32b487b535@nixpkgs.nixlore.dev>
In-Reply-To: <132952@nixpkgs.nixlore.dev>
References: <132952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132952/commits/5a32b487b535977ac6f46f2bf638a99c3b984b20
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/bochs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/bochs/default.nix b/pkgs/applications/virtualization/bochs/default.nix
index 2fe6555ad991..5f3b31870dc1 100644
--- a/pkgs/applications/virtualization/bochs/default.nix
+++ b/pkgs/applications/virtualization/bochs/default.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     docbook_xml_dtd_45
     docbook_xsl
+    libtool
     pkg-config
   ];
   buildInputs = [
@@ -37,7 +38,6 @@ stdenv.mkDerivation rec {
     curl
     gtk2
     libGL
-    libtool
     libGLU
     libX11
     libXpm
@@ -131,4 +131,4 @@ stdenv.mkDerivation rec {
   };
 }
 # TODO: a better way to organize the options
-# TODO: docbook (install docbook-tools from RedHat mirrors can help)
+# TODO: docbook (docbook-tools from RedHat mirrors should help)
