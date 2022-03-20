From: "P. R. d. O" <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpress: 5.8.3 -> 5.8.4 (security)
Date: Sun, 20 Mar 2022 12:23:28 +0000
Message-ID: <164966.patch.a38cc57e9576@nixpkgs.nixlore.dev>
In-Reply-To: <164966@nixpkgs.nixlore.dev>
References: <164966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164966/commits/a38cc57e95769aba8f7afffaad8564c72e256153
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://wordpress.org/support/wordpress-version/version-5-8-4/#maintenance-updates

(corresponding to f7563d829596519afd058c3a88f0c8f803b71947)
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index b3888b7b32a1..b25079485f95 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "wordpress";
-  version = "5.8.3";
+  version = "5.8.4";
 
   src = fetchurl {
     url = "https://wordpress.org/${pname}-${version}.tar.gz";
-    sha256 = "sha256-1OuhoP+QRZrbdThI/npWbOchLR3MnrH7+lFRf5oVPaU=";
+    sha256 = "1i20lx1agprwkq5sjr8xfk09rzlns4ya3hnwi4r8mjngg4zilyhf";
   };
 
   installPhase = ''
