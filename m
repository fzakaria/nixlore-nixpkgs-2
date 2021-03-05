From: "dansbandit" <johnnyponny93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polar-bookshelf: 1.13.10 -> 1.100.14
Date: Fri, 05 Mar 2021 05:42:59 +0000
Message-ID: <115162.patch.cd34edee6492@nixpkgs.nixlore.dev>
In-Reply-To: <115162@nixpkgs.nixlore.dev>
References: <115162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115162/commits/cd34edee6492c03f6d08ad9afdb516f772b4601b
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polar-bookshelf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
index fc86b2e885de..f309b2924008 100644
--- a/pkgs/applications/misc/polar-bookshelf/default.nix
+++ b/pkgs/applications/misc/polar-bookshelf/default.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation rec {
   pname = "polar-bookshelf";
-  version = "1.13.10";
+  version = "1.100.14";
 
   # fetching a .deb because there's no easy way to package this Electron app
   src = fetchurl {
     url = "https://github.com/burtonator/polar-bookshelf/releases/download/v${version}/polar-bookshelf-${version}-amd64.deb";
-    sha256 = "1bxcyf6n2m5x1z8ic6kzskinyyc6lh6nj0bycbwc524n6ms5j99p";
+    sha256 = "e716be370bb4a75c790cb9f518d2341c3b7b1ad046a0543ff6a1937aaf6e0605";
   };
 
   buildInputs = [
