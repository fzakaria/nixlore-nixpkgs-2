From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coreboot-utils: 4.14 -> 4.15
Date: Mon, 01 Nov 2021 03:54:48 +0000
Message-ID: <144071.patch.1bff1f4c9750@nixpkgs.nixlore.dev>
In-Reply-To: <144071@nixpkgs.nixlore.dev>
References: <144071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144071/commits/1bff1f4c9750a35d4486d2637d706c6666926e5a
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest release.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/tools/misc/coreboot-utils/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
index a3e118383891..eeaa6d21b23d 100644
--- a/pkgs/tools/misc/coreboot-utils/default.nix
+++ b/pkgs/tools/misc/coreboot-utils/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchgit, zlib, pciutils, coreutils, acpica-tools, makeWrapper, gnugrep, gnused, file, buildEnv }:
 
 let
-  version = "4.14";
+  version = "4.15";
 
   commonMeta = with lib; {
     description = "Various coreboot-related tools";
@@ -16,8 +16,8 @@ let
 
     src = fetchgit {
       url = "https://review.coreboot.org/coreboot";
-      rev = version;
-      sha256 = "00xr74yc0kj9rrqa1a8b7bih865qlp9i4zs67ysavkfrjrwwssxm";
+      rev = "18b34f98ba55f10cb7a0d9e8cbbe2b0e3387d843";
+      sha256 = "05vbxnkqnqk77kr1p1xyfs98m34p9jw5v2mvikif7yvnc0cs89sg";
     };
 
     enableParallelBuilding = true;
