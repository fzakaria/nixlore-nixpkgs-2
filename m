From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] gdal: don't depend on kea
Date: Tue, 28 Jun 2022 04:24:35 +0000
Message-ID: <179406.patch.80703c4155cf@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406/commits/80703c4155cf59431ae1c595e203334b806278f7
X-GitHub-Login: dotlambda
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
