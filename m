From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] icecat-bin: Fixed dependencies
Date: Fri, 02 Jul 2021 08:14:45 +0000
Message-ID: <128961.patch.16d173961d95@nixpkgs.nixlore.dev>
In-Reply-To: <128961@nixpkgs.nixlore.dev>
References: <128961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128961/commits/16d173961d95261c645099a06327e7a0e2130cee
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/icecat-bin/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/icecat-bin/default.nix b/pkgs/applications/networking/browsers/icecat-bin/default.nix
index 51d2516edb03..de5a852d186e 100644
--- a/pkgs/applications/networking/browsers/icecat-bin/default.nix
+++ b/pkgs/applications/networking/browsers/icecat-bin/default.nix
@@ -43,7 +43,6 @@
 , systemd
 , at-spi2-atk
 , at-spi2-core
-, xlibs
 }:
 
 let
@@ -106,7 +105,7 @@ stdenv.mkDerivation rec {
     nspr
     nss
     pango
-    xlibs.libXt
+    xorg.libXt
     stdenv.cc.cc.lib
   ];
 
