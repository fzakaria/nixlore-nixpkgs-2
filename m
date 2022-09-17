From: "Lily Ritter" <lilyri@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] discord: 0.0.19 -> 0.0.20
Date: Sat, 17 Sep 2022 16:44:36 +0000
Message-ID: <191684.patch.dac2ff1a6aa9@nixpkgs.nixlore.dev>
In-Reply-To: <191684@nixpkgs.nixlore.dev>
References: <191684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191684/commits/dac2ff1a6aa99e3c159a38ad2287a3b95b5685c8
X-GitHub-Login: SDAChess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3fcf17c3484955b73d2e92efd3ab0da3176e02b1)
---
 .../networking/instant-messengers/discord/default.nix      | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index ab471ef47fb7..97df3865209b 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -2,7 +2,7 @@
 let
   inherit (pkgs) callPackage fetchurl;
   versions = if stdenv.isLinux then {
-    stable = "0.0.18";
+    stable = "0.0.20";
     ptb = "0.0.29";
     canary = "0.0.135";
   } else {
@@ -19,9 +19,8 @@ let
   in {
     x86_64-linux = {
       stable = fetchurl {
-        url =
-          "https://dl.discordapp.net/apps/linux/${version}/discord-${version}.tar.gz";
-        sha256 = "1hl01rf3l6kblx5v7rwnwms30iz8zw6dwlkjsx2f1iipljgkh5q4";
+        url = "https://dl.discordapp.net/apps/linux/${version}/discord-${version}.tar.gz";
+        sha256 = "3f7yuxigEF3e8qhCetCHKBtV4XUHsx/iYiaCCXjspYw=";
       };
       ptb = fetchurl {
         url =
