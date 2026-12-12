From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samira: fix build with system sqlite
Date: Sat, 12 Dec 2026 22:36:27 +0000
Message-ID: <601562.patch.781bd7593207@nixpkgs.nixlore.dev>
In-Reply-To: <601562@nixpkgs.nixlore.dev>
References: <601562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601562/commits/781bd7593207e9b3c881db131f8e37914dd4c3b7
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
