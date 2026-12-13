From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpcs: 0.8.5 -> 0.8.6
Date: Sun, 13 Dec 2026 12:36:21 +0000
Message-ID: <601830.patch.f1e7d06b2e50@nixpkgs.nixlore.dev>
In-Reply-To: <601830@nixpkgs.nixlore.dev>
References: <601830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601830/commits/f1e7d06b2e504404fb94f10e386009dfb0b853c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpcs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vp/vpcs/package.nix b/pkgs/by-name/vp/vpcs/package.nix
index 0ac95f329d07..e80826fa5efc 100644
--- a/pkgs/by-name/vp/vpcs/package.nix
+++ b/pkgs/by-name/vp/vpcs/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vpcs";
-  version = "0.8.5";
+  version = "0.8.6";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "GNS3";
     repo = "vpcs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8urJy4eKHF3CSQtZ4bksNHnRx9KNVb1OYYjDNMTf0ZI=";
+    hash = "sha256-gjMmpvr1BdIVudVtX62tVK9aML/5cH6iOTWrCtyvoO0=";
   };
 
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc $(CCOPT)" ];
