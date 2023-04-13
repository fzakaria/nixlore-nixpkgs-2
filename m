From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma5Packages.kwin: 5.27.4 -> 5.27.4.1
Date: Thu, 13 Apr 2023 08:24:56 +0000
Message-ID: <225983.patch.bc42752a6fc0@nixpkgs.nixlore.dev>
In-Reply-To: <225983@nixpkgs.nixlore.dev>
References: <225983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225983/commits/bc42752a6fc0afff45c08da69ee15fb7d9bad421
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #225958
---
 pkgs/desktops/plasma-5/srcs.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index 221239f0235d..22cc1b4dcd58 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -204,11 +204,11 @@
     };
   };
   kwin = {
-    version = "5.27.4";
+    version = "5.27.4.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.27.4/kwin-5.27.4.tar.xz";
-      sha256 = "1d76m6vp9kg4qgr62ppb5wyi7g49j84kzb75zqkq5racsr9r0i2q";
-      name = "kwin-5.27.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.27.4/kwin-5.27.4.1.tar.xz";
+      sha256 = "1c821szi4vvxc0aw49nb2xbdgnkc1pl5hadpvc9m4l18qly1v7xk";
+      name = "kwin-5.27.4.1.tar.xz";
     };
   };
   kwrited = {
