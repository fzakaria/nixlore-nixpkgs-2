From: "flozy" <info@florian-nusser.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added qtbase in mkDerivation
Date: Sat, 07 Nov 2020 17:58:25 +0000
Message-ID: <103094.patch.4c0fe98102a3@nixpkgs.nixlore.dev>
In-Reply-To: <103094@nixpkgs.nixlore.dev>
References: <103094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103094/commits/4c0fe98102a3aa897fcf85a0a9703e7e9e7b1692
X-GitHub-Login: flozy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error: https://github.com/NixOS/nixpkgs/issues/103033
Error description is here: https://nixos.wiki/wiki/Qt   Paragraph: qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
https://github.com/NixOS/nixpkgs/issues/65399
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
