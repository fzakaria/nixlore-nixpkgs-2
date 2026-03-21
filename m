From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhdhomerun: 20250506 -> 20261212
Date: Sat, 21 Mar 2026 12:59:36 +0000
Message-ID: <501936.patch.9c6e75cfffc1@nixpkgs.nixlore.dev>
In-Reply-To: <501936@nixpkgs.nixlore.dev>
References: <501936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501936/commits/9c6e75cfffc197f66c3dca8841bd40a0797cfce0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhdhomerun/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libhdhomerun/package.nix b/pkgs/by-name/li/libhdhomerun/package.nix
index 412c7332e805..352ad223fb3f 100644
--- a/pkgs/by-name/li/libhdhomerun/package.nix
+++ b/pkgs/by-name/li/libhdhomerun/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libhdhomerun";
-  version = "20250506";
+  version = "20261212";
 
   src = fetchurl {
     url = "https://download.silicondust.com/hdhomerun/libhdhomerun_${finalAttrs.version}.tgz";
-    hash = "sha256-h5sbxHbJuT537igKhPwRV+fMR9Q+2cg5jYiorF81wDQ=";
+    hash = "sha256-ouAvt0CWoCn8ZFb2osPy78u9TT0KxenFXpSURKtOb0I=";
   };
 
   patches = [
