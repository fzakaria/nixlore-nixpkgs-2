From: =?utf-8?q?Manuel_B=C3=A4renz?= <m.baerenz@sonnen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv: Fix emulator
Date: Mon, 20 Jun 2022 12:36:17 +0000
Message-ID: <178322.patch.0856383b2629@nixpkgs.nixlore.dev>
In-Reply-To: <178322@nixpkgs.nixlore.dev>
References: <178322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178322/commits/0856383b2629ee49066f7db06c0854f66883a3ff
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/emulator.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index 41a2dd709137..94a76078c477 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -13,7 +13,7 @@ deployAndroidPackage {
       zlib
       ncurses5
       stdenv.cc.cc
-      i686.glibc
+      pkgs_i686.glibc
       expat
       freetype
       nss
