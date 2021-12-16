From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papermc: 1.17.1r399 -> 1.17.1r400
Date: Thu, 16 Dec 2021 19:47:48 +0000
Message-ID: <151008.patch.8324a50b1642@nixpkgs.nixlore.dev>
In-Reply-To: <151008@nixpkgs.nixlore.dev>
References: <151008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151008/commits/8324a50b1642af95e3f86df1fe086a0796f087b2
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updating again to get the latest log4j
---
 pkgs/games/papermc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
index e1554bdcb410..8c08b5fe12a1 100644
--- a/pkgs/games/papermc/default.nix
+++ b/pkgs/games/papermc/default.nix
@@ -1,10 +1,10 @@
 { lib, stdenv, fetchurl, bash, jre }:
 let
   mcVersion = "1.17.1";
-  buildNum = "399";
+  buildNum = "400";
   jar = fetchurl {
     url = "https://papermc.io/api/v2/projects/paper/versions/${mcVersion}/builds/${buildNum}/downloads/paper-${mcVersion}-${buildNum}.jar";
-    sha256 = "01374201dkzrx28phy87wji7kzjwx8bpjzv85bjl6672ziskbmpd";
+    sha256 = "O46njij19SJO9pJ2LjYVDhbDUukVn2ywDbRmoN54fzg=";
   };
 in stdenv.mkDerivation {
   pname = "papermc";
