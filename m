From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] watchmate: fix build
Date: Wed, 14 Jun 2023 23:33:39 +0000
Message-ID: <237849.patch.fb455cedc86b@nixpkgs.nixlore.dev>
In-Reply-To: <237849@nixpkgs.nixlore.dev>
References: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849/commits/fb455cedc86bd76bab8817a82c9324d60c74b735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/watchmate/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/watchmate/default.nix b/pkgs/applications/misc/watchmate/default.nix
index db1faf246373..198d2bea0bea 100644
--- a/pkgs/applications/misc/watchmate/default.nix
+++ b/pkgs/applications/misc/watchmate/default.nix
@@ -9,6 +9,7 @@
 , openssl
 , wrapGAppsHook4
 , glib
+, zstd
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -40,6 +41,7 @@ rustPlatform.buildRustPackage rec {
     bluez
     dbus
     openssl
+    zstd
   ];
 
   postInstall = ''
