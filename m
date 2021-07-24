From: "Aleksandr Petrosyan" <a-p-petrosyan@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] [yandex-disk] fixed sha256 sum
Date: Sat, 24 Jul 2021 23:26:16 +0000
Message-ID: <131403.patch.2a360368c6dc@nixpkgs.nixlore.dev>
In-Reply-To: <131403@nixpkgs.nixlore.dev>
References: <131403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131403/commits/2a360368c6dc9d8b5f84f9142bc93735dd43c734
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0e4c91dbeb7c0e7f38c825b2ed499b15b3ed44bf)
---
 pkgs/tools/filesystems/yandex-disk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/yandex-disk/default.nix b/pkgs/tools/filesystems/yandex-disk/default.nix
index c4fea784844e..0103d65d3c98 100644
--- a/pkgs/tools/filesystems/yandex-disk/default.nix
+++ b/pkgs/tools/filesystems/yandex-disk/default.nix
@@ -4,12 +4,12 @@ let
   p = if stdenv.is64bit then {
       arch = "x86_64";
       gcclib = "${stdenv.cc.cc.lib}/lib64";
-      sha256 = "d61bf5c9bd285246f0e47fa529049e21cc187eb3";
+      sha256 = "e4f579963199f05476657f0066beaa32d1261aef2203382f3919e1ed4bc4594e";
     }
     else {
       arch = "i386";
       gcclib = "${stdenv.cc.cc.lib}/lib";
-      sha256 = "929f530a7b31f95a7ae3e6a2a40c60f2f4f16fee";
+      sha256 = "69113bf33ba0c57a363305b76361f2866c3b8394b173eed0f49db1f50bfe0373";
     };
 in
 stdenv.mkDerivation rec {
