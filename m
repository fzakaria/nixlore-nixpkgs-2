From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dpkg: 1.21.1ubuntu2.1 -> 1.21.9ubuntu1
Date: Wed, 02 Nov 2022 07:59:10 +0000
Message-ID: <199121.patch.22a31d443ca0@nixpkgs.nixlore.dev>
In-Reply-To: <199121@nixpkgs.nixlore.dev>
References: <199121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199121/commits/22a31d443ca098aa9bba1236f94848cb40846a76
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://launchpad.net/debian/+source/dpkg/1.21.2
https://launchpad.net/debian/+source/dpkg/1.21.3
https://launchpad.net/debian/+source/dpkg/1.21.4
https://launchpad.net/debian/+source/dpkg/1.21.5
https://launchpad.net/debian/+source/dpkg/1.21.6
https://launchpad.net/debian/+source/dpkg/1.21.7
https://launchpad.net/debian/+source/dpkg/1.21.8
https://launchpad.net/debian/+source/dpkg/1.21.9
---
 pkgs/tools/package-management/dpkg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/dpkg/default.nix b/pkgs/tools/package-management/dpkg/default.nix
index f92a7b23280f..55ada5f8af22 100644
--- a/pkgs/tools/package-management/dpkg/default.nix
+++ b/pkgs/tools/package-management/dpkg/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   pname = "dpkg";
-  version = "1.21.1ubuntu2.1";
+  version = "1.21.9ubuntu1";
 
   src = fetchurl {
     url = "mirror://ubuntu/pool/main/d/dpkg/dpkg_${version}.tar.xz";
-    sha256 = "sha256-YvVQbQn2MhOIOE43VO0H1QsKIYCsjNAFzKMoFeSrqZk=";
+    sha256 = "sha256-TW1QQEqzf2RgV+1RneBlm+jpdZ12bbXSZLoc+LGPuxY=";
   };
 
   configureFlags = [
