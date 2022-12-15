From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_xdg-desktop-portal:_1.15.0_=E2=86=92_1.16.0?=
Date: Thu, 15 Dec 2022 13:45:31 +0000
Message-ID: <206248.patch.94cc90f0d15a@nixpkgs.nixlore.dev>
In-Reply-To: <206248@nixpkgs.nixlore.dev>
References: <206248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206248/commits/94cc90f0d15a2d0bd7c2af20689c082df5d5b963
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/flatpak/xdg-desktop-portal/releases/tag/1.16.0

SUMMARY: total=6; passed=4; skipped=0; failed=2; user=1.1s; system=0.9s; maxrss=26012
FAIL: xdg-desktop-portal/test-portals.test (Child process killed by signal 6)
FAIL: xdg-desktop-portal/test-document-fuse.sh.test (Child process killed by signal 9)
---
 pkgs/development/libraries/xdg-desktop-portal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
index 438940f3bac6..2cadab4a6742 100644
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal";
-  version = "1.15.0";
+  version = "1.16.0";
 
   outputs = [ "out" "installedTests" ];
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "flatpak";
     repo = "xdg-desktop-portal";
     rev = finalAttrs.version;
-    sha256 = "sha256-Kw3zJeGwPfw1fDo8HsgYmrpgCk/PUvWZPRloKJNAJVc=";
+    sha256 = "sha256-5VNauinTvZrSaQzyP/quL/3p2RPcTJUDLscEQMJpvYA=";
   };
 
   patches = [
