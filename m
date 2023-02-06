From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgpool: 4.3.3 -> 4.3.5
Date: Mon, 06 Feb 2023 21:20:51 +0000
Message-ID: <214999.patch.f13cc03e6730@nixpkgs.nixlore.dev>
In-Reply-To: <214999@nixpkgs.nixlore.dev>
References: <214999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214999/commits/f13cc03e6730263a85500a1607e3f76c7872d6d3
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-22332

https://www.pgpool.net/docs/latest/en/html/release-4-3-4.html
https://www.pgpool.net/docs/latest/en/html/release-4-3-5.html
---
 pkgs/servers/sql/pgpool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/pgpool/default.nix b/pkgs/servers/sql/pgpool/default.nix
index 10b8871c5786..b0d2fd395526 100644
--- a/pkgs/servers/sql/pgpool/default.nix
+++ b/pkgs/servers/sql/pgpool/default.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation rec {
   pname = "pgpool-II";
-  version = "4.3.3";
+  version = "4.3.5";
 
   src = fetchurl {
     url = "https://www.pgpool.net/mediawiki/download.php?f=pgpool-II-${version}.tar.gz";
     name = "pgpool-II-${version}.tar.gz";
-    sha256 = "sha256-bHNDS67lgThqlVX+WWKL9GeCD31b2+M0F2g5mgOCyXk=";
+    sha256 = "sha256-wiC/142gYBvEbSKxVVsPGFUMVSjOjEDTJ0HO+u0j4jQ=";
   };
 
   buildInputs = [
