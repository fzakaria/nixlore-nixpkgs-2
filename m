From: "Lorenz Leutgeb" <lorenz@leutgeb.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frostwire: 6.6.7 -> 6.9.3
Date: Tue, 13 Apr 2021 22:09:40 +0000
Message-ID: <119375.patch.fc84b559b45f@nixpkgs.nixlore.dev>
In-Reply-To: <119375@nixpkgs.nixlore.dev>
References: <119375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119375/commits/fc84b559b45ffacb8f0cb3cf9a74bfd7ead09fe9
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/frostwire/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/frostwire/default.nix b/pkgs/applications/networking/p2p/frostwire/default.nix
index 4253969a30ad..70e37507e125 100644
--- a/pkgs/applications/networking/p2p/frostwire/default.nix
+++ b/pkgs/applications/networking/p2p/frostwire/default.nix
@@ -1,14 +1,14 @@
 { lib, stdenv, fetchFromGitHub, gradle, perl, jre, makeWrapper, makeDesktopItem, mplayer }:
 
 let
-  version = "6.6.7-build-529";
+  version = "6.9.3-build-305";
   name = "frostwire-desktop-${version}";
 
   src = fetchFromGitHub {
     owner = "frostwire";
     repo = "frostwire";
     rev = name;
-    sha256 = "03wdj2kr8akzx8m1scvg98132zbaxh81qjdsxn2645b3gahjwz0m";
+    sha256 = "0xkvvmqy9kb2swgb466kqabw764f6acglmqidd4i9q2jck422xq3";
   };
 
   desktopItem = makeDesktopItem {
