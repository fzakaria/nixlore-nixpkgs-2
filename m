From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] u-boot: 22.01 -> 22.07
Date: Tue, 16 Aug 2022 14:23:54 +0000
Message-ID: <186971.patch.a9d5080bd43f@nixpkgs.nixlore.dev>
In-Reply-To: <186971@nixpkgs.nixlore.dev>
References: <186971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186971/commits/a9d5080bd43f56a77799cfa3a5b56d3dc5018b7f
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index acb9675213d2..7dd88a5b3119 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -20,10 +20,10 @@
 }:
 
 let
-  defaultVersion = "2022.01";
+  defaultVersion = "2022.07";
   defaultSrc = fetchurl {
     url = "ftp://ftp.denx.de/pub/u-boot/u-boot-${defaultVersion}.tar.bz2";
-    hash = "sha256-gbRUMifbIowD+KG/XdvIE7C7j2VVzkYGTvchpvxoBBM=";
+    hash = "sha256-krCOtJwk2hTBrb9wpxro83zFPutCMOhZrYtnM9E9z14=";
   };
   buildUBoot = lib.makeOverridable ({
     version ? null
