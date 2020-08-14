From: "TheUserCreated" <47259856+TheUserCreated@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update papermc to 1.16.1
Date: Fri, 14 Aug 2020 01:20:31 +0000
Message-ID: <95386.patch.967a1e0c0224@nixpkgs.nixlore.dev>
In-Reply-To: <95386@nixpkgs.nixlore.dev>
References: <95386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95386/commits/967a1e0c02249cee923525388d7442284fbe0969
X-GitHub-Login: TheUserCreated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated the version, build number, and sha256 sum
---
 pkgs/games/papermc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
index 9695a3500586..a201e9c9592c 100644
--- a/pkgs/games/papermc/default.nix
+++ b/pkgs/games/papermc/default.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchurl, jre }:
 let
-  mcVersion = "1.15.2";
-  buildNum = "161";
+  mcVersion = "1.16.1";
+  buildNum = "135";
   jar = fetchurl {
     url = "https://papermc.io/api/v1/paper/${mcVersion}/${buildNum}/download";
-    sha256 = "1jngj5djs1fjdj25wg9iszw0dsp56f386j8ydms7x4ky8s8kxyms";
+    sha256 = "0vh7bqvbfjmb3d1di2i3rx82fjh1mdnisqfxizamzaqq90ffh6rx";
   };
 in stdenv.mkDerivation {
   pname = "papermc";
