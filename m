From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] electron_24: init at 24.1.2
Date: Wed, 17 May 2023 21:35:52 +0000
Message-ID: <232502.patch.1685ea573c7a@nixpkgs.nixlore.dev>
In-Reply-To: <232502@nixpkgs.nixlore.dev>
References: <232502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232502/commits/1685ea573c7aa981dd16d2e507ff21dbc88037d1
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/electron/electron/releases/tag/v24.0.0
https://github.com/electron/electron/releases/tag/v24.1.0
https://github.com/electron/electron/releases/tag/v24.1.1
https://github.com/electron/electron/releases/tag/v24.1.2
(cherry picked from commit e6d382d3887e930ffe8733192ecb33ed63fe0925)
---
 pkgs/development/tools/electron/default.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix             | 3 ++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/default.nix b/pkgs/development/tools/electron/default.nix
index ae7d8fbc7bcb..4a374ead8059 100644
--- a/pkgs/development/tools/electron/default.nix
+++ b/pkgs/development/tools/electron/default.nix
@@ -168,4 +168,13 @@ rec {
     aarch64-darwin = "49b0357aa21f317832dd8f620ff18cbf6bcd9aef264113ac67b9d306186c8eef";
     headers = "1jq77kqkcy234nsqlizkcmzqs3wsy53438r4cnhhyfr6zx50f5sb";
   };
+
+  electron_24 = mkElectron "24.1.2" {
+    armv7l-linux = "dc190382e38e18851d37ff0f901a9737a3e59bf1b5f7171cb65d167f244e6712";
+    aarch64-linux = "a66dc286a43e92ddcb1c03df9019ee8db19a3f27381ac9273bf3996f322fdab7";
+    x86_64-linux = "a5b3c6d9847733e705b3c5cc7694f3bcb4996f7047bb8c02dd443ad27258f7f8";
+    x86_64-darwin = "ffe6a7c23d360b31bbc4dc05e05eb15b4261e72f1aac7d98ca7fbbd29bbba5e7";
+    aarch64-darwin = "3644b29ab2dde6cac0ac455fb5e965f739c4faaaad7e678bd4379c72723ea40a";
+    headers = "1p5g6nj3lrv068gsfcr5nyiv1ayb7s4gximbkpvbv5znnrlsn9q6";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88afb7a5c3f0..6170ecee6d10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16403,7 +16403,8 @@ with pkgs;
     electron_20
     electron_21
     electron_22
-    electron_23;
+    electron_23
+    electron_24;
 
   autobuild = callPackage ../development/tools/misc/autobuild { };
 
