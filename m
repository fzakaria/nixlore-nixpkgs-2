From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plasma-mobile: Add kirigami-addons dependency
Date: Thu, 01 Dec 2022 03:27:46 +0000
Message-ID: <203863.patch.04568a04cebd@nixpkgs.nixlore.dev>
In-Reply-To: <203863@nixpkgs.nixlore.dev>
References: <203863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203863/commits/04568a04cebd20cdad199cc6f96c0762e677e3cb
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This dependency is not verified at build time.

With it missing, the shell seemed to work, except the KCM and the
desktop configuration panels were empty.
---
 pkgs/desktops/plasma-5/plasma-mobile/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/plasma-5/plasma-mobile/default.nix b/pkgs/desktops/plasma-5/plasma-mobile/default.nix
index ce0da404bb59..22ea8bf78252 100644
--- a/pkgs/desktops/plasma-5/plasma-mobile/default.nix
+++ b/pkgs/desktops/plasma-5/plasma-mobile/default.nix
@@ -16,6 +16,7 @@
 , kconfig
 , krunner
 , kinit
+, kirigami-addons
 , kwayland
 , kwin
 , plasma-framework
@@ -50,6 +51,7 @@ mkDerivation {
     kconfig
     krunner
     kinit
+    kirigami-addons
     kwayland
     kwin
     plasma-framework
