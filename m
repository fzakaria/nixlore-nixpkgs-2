From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsodium: 1.0.22-unstable-2026-11-07 -> 1.0.22-unstable-2026-12-12
Date: Sun, 13 Dec 2026 18:05:41 +0000
Message-ID: <601953.patch.347ad080d3f2@nixpkgs.nixlore.dev>
In-Reply-To: <601953@nixpkgs.nixlore.dev>
References: <601953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601953/commits/347ad080d3f29ea87f8019253420d8df72df4afa
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsodium/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsodium/package.nix b/pkgs/by-name/li/libsodium/package.nix
index e07994bb8508..bb5f6f380adb 100644
--- a/pkgs/by-name/li/libsodium/package.nix
+++ b/pkgs/by-name/li/libsodium/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsodium";
-  version = "1.0.22-unstable-2026-11-26";
+  version = "1.0.22-unstable-2026-12-12";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,8 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "jedisct1";
     repo = "libsodium";
-    rev = "05de1ce8088d4281a6264800070baf4ddf17b6a4";
-    hash = "sha256-ls7hqyG5Cy4qsUZCar0Uai0HngyPTqMRA4I+zFAUbu4=";
+    rev = "bbcf6a652316aff1de0f1825db23777d5a711f22";
+    hash = "sha256-O9r16oO09QwwDQWb2sBfq2/GigwFojNXZlsQU/BEtt0=";
   };
 
   outputs = [
