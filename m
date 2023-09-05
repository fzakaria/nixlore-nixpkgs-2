From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harmonist: 0.4.1 -> 0.5.1
Date: Tue, 05 Sep 2023 01:44:42 +0000
Message-ID: <253341.patch.d966364bafa6@nixpkgs.nixlore.dev>
In-Reply-To: <253341@nixpkgs.nixlore.dev>
References: <253341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253341/commits/d966364bafa6ab91a0738d41791359be9ec7da41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/harmonist/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/harmonist/default.nix b/pkgs/games/harmonist/default.nix
index 658de97af29c6..c08ed624959d1 100644
--- a/pkgs/games/harmonist/default.nix
+++ b/pkgs/games/harmonist/default.nix
@@ -2,14 +2,14 @@
 
 buildGoModule rec {
   pname = "harmonist";
-  version = "0.4.1";
+  version = "0.5.1";
 
   src = fetchurl {
     url = "https://download.tuxfamily.org/harmonist/releases/${pname}-${version}.tar.gz";
-    hash = "sha256-mtvvdim0CNtdM+/VU2j+FE2oLpt0Tz1/tNTa9H/FS6U=";
+    hash = "sha256-NkUrBvOOs6yctW4CVRpJNcdfdPvUJZp9HaWLS7eO4yE=";
   };
 
-  vendorHash = "sha256-SrvJXTyLtPZ2PyhSZz/gJvuso9r7e5NbGe7EJRf2XlI=";
+  vendorHash = "sha256-0DV32a2LYnfYzg/tqwear9uaaahNUIi0M8uWlXOQ5Ic=";
 
   ldflags = [ "-s" "-w" ];
 
