From: "Tom Hall" <tahall256@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kalendar: add missing dependency kirigami-addons
Date: Wed, 22 Feb 2023 14:07:43 +0000
Message-ID: <217694.patch.a4e755b5c5c2@nixpkgs.nixlore.dev>
In-Reply-To: <217694@nixpkgs.nixlore.dev>
References: <217694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217694/commits/a4e755b5c5c2c0ae3ea63de0791072e19e1e3496
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 68aa4eb8624df77e2934700bd0740315bdeb9e0a)
---
 pkgs/applications/kde/kalendar.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/kde/kalendar.nix b/pkgs/applications/kde/kalendar.nix
index a762d605a32b..ba4449ec506d 100644
--- a/pkgs/applications/kde/kalendar.nix
+++ b/pkgs/applications/kde/kalendar.nix
@@ -13,6 +13,7 @@
 , qqc2-desktop-style
 
 , kirigami2
+, kirigami-addons
 , kdbusaddons
 , ki18n
 , kcalendarcore
@@ -55,6 +56,7 @@ mkDerivation rec {
     qqc2-desktop-style
 
     kirigami2
+    kirigami-addons
     kdbusaddons
     ki18n
     kcalendarcore
