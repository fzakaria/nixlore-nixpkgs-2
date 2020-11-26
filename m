From: "flozy" <info@florian-nusser.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krusader: add qtbase
Date: Thu, 26 Nov 2020 23:19:20 +0000
Message-ID: <105095.patch.d7d48db43605@nixpkgs.nixlore.dev>
In-Reply-To: <105095@nixpkgs.nixlore.dev>
References: <105095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105095/commits/d7d48db4360549be82a91f6492d623c829512035
X-GitHub-Login: flozy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/krusader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/krusader/default.nix b/pkgs/applications/misc/krusader/default.nix
index 585dfe3e04f1..82a75c70f47b 100644
--- a/pkgs/applications/misc/krusader/default.nix
+++ b/pkgs/applications/misc/krusader/default.nix
@@ -1,5 +1,5 @@
 {
-  mkDerivation, fetchurl, lib,
+  mkDerivation, fetchurl, lib, qtbase,
   extra-cmake-modules, kdoctools, wrapGAppsHook,
   karchive, kconfig, kcrash, kguiaddons, kinit, kparts, kwindowsystem
 }:
