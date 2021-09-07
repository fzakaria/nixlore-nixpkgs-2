From: "Jessica Chen" <jessica.scoltock@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sidequest: 0.10.19 -> 0.10.24
Date: Tue, 07 Sep 2021 02:35:23 +0000
Message-ID: <136949.patch.a03dc132a5cf@nixpkgs.nixlore.dev>
In-Reply-To: <136949@nixpkgs.nixlore.dev>
References: <136949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136949/commits/a03dc132a5cf07424201cf860b471ae926ff602e
X-GitHub-Login: Aegyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sidequest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/sidequest/default.nix b/pkgs/applications/misc/sidequest/default.nix
index c83cd7726591..a1be4a6b52eb 100644
--- a/pkgs/applications/misc/sidequest/default.nix
+++ b/pkgs/applications/misc/sidequest/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, fetchurl, buildFHSUserEnv, makeDesktopItem, makeWrapper, atomEnv, libuuid, at-spi2-atk, icu, openssl, zlib }:
   let
     pname = "sidequest";
-    version = "0.10.19";
+    version = "0.10.24";
 
     desktopItem = makeDesktopItem rec {
       name = "SideQuest";
@@ -16,7 +16,7 @@
 
       src = fetchurl {
         url = "https://github.com/SideQuestVR/SideQuest/releases/download/v${version}/SideQuest-${version}.tar.xz";
-        sha256 = "14zqp12nigc4kv6hppyx2s59mmriimnzczay4xi3vh7zcw207px2";
+        sha256 = "0bnd16f22sgy67z3d6rf4z20n56ljxczsql455p2j6kck5f75lh4";
       };
 
       nativeBuildInputs = [ makeWrapper ];
