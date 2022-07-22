From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] gdal: don't depend on kea
Date: Fri, 22 Jul 2022 22:55:17 +0000
Message-ID: <182516.patch.c05eaa14c63f@nixpkgs.nixlore.dev>
In-Reply-To: <182516@nixpkgs.nixlore.dev>
References: <182516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182516/commits/c05eaa14c63fa1351434cea6128969a9239896de
X-GitHub-Login: rtimush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual (optional) dependency is http://www.kealib.org/.
---
 pkgs/development/libraries/gdal/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index 92637c148cda..382806005da1 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -34,7 +34,6 @@
 , json_c
 , libjxl
 , libhwy
-, kea
 , lerc
 , xz
 , libxml2
@@ -119,7 +118,6 @@ stdenv.mkDerivation rec {
     json_c
     libjxl
     libhwy  # required by libjxl
-    kea
     lerc
     xz
     libxml2
