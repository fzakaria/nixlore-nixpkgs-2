From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samira: fix build with system sqlite
Date: Sun, 13 Dec 2026 14:06:50 +0000
Message-ID: <601870.patch.6a168e26bbd3@nixpkgs.nixlore.dev>
In-Reply-To: <601870@nixpkgs.nixlore.dev>
References: <601870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601870/commits/6a168e26bbd36fcf5b4326590c903c9e462198a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 781bd7593207e9b3c881db131f8e37914dd4c3b7)
---
 pkgs/by-name/sa/samira/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sa/samira/package.nix b/pkgs/by-name/sa/samira/package.nix
index 5b5a0b5cc5f7..58de358d3629 100644
--- a/pkgs/by-name/sa/samira/package.nix
+++ b/pkgs/by-name/sa/samira/package.nix
@@ -11,6 +11,7 @@
   openssl,
   pkg-config,
   rustPlatform,
+  sqlite,
   webkitgtk_4_1,
   wrapGAppsHook4,
 }:
@@ -48,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     glib-networking
     libayatana-appindicator
     openssl
+    sqlite
     webkitgtk_4_1
   ];
 
