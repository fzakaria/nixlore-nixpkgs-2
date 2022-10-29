From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] miniupnpc_2: 2.1.20190625 -> 2.2.4
Date: Sat, 29 Oct 2022 08:29:12 +0000
Message-ID: <198431.patch.7cce48d5970c@nixpkgs.nixlore.dev>
In-Reply-To: <198431@nixpkgs.nixlore.dev>
References: <198431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198431/commits/7cce48d5970c234072b2d35113ce3368625fd64e
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/miniupnpc/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/miniupnpc/default.nix b/pkgs/tools/networking/miniupnpc/default.nix
index 65adb3c5eb89..019e99c82337 100644
--- a/pkgs/tools/networking/miniupnpc/default.nix
+++ b/pkgs/tools/networking/miniupnpc/default.nix
@@ -6,8 +6,7 @@ let
       pname = "miniupnpc";
       inherit version;
       src = fetchurl {
-        name = "${pname}-${version}.tar.gz";
-        url = "http://miniupnp.free.fr/files/download.php?file=${pname}-${version}.tar.gz";
+        url = "https://miniupnp.tuxfamily.org/files/${pname}-${version}.tar.gz";
         inherit sha256;
       };
 
@@ -24,7 +23,7 @@ let
       '';
 
       meta = with lib; {
-        homepage = "http://miniupnp.free.fr/";
+        homepage = "https://miniupnp.tuxfamily.org/";
         description = "A client that implements the UPnP Internet Gateway Device (IGD) specification";
         platforms = with platforms; linux ++ freebsd ++ darwin;
         license = licenses.bsd3;
@@ -32,8 +31,8 @@ let
     };
 in {
   miniupnpc_2 = generic {
-    version = "2.1.20190625";
-    sha256 = "1yqp0d8x5ldjfma5x2vhpg1aaafdg0470ismccixww3rzpbza8w7";
+    version = "2.2.4";
+    sha256 = "0jrc84lkc7xb53rb8dbswxrxj21ndj1iiclmk3r9wkp6xm55w6j8";
   };
   miniupnpc_1 = generic {
     version = "1.9.20160209";
