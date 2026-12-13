From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffyml: 1.8.3 -> 1.8.5
Date: Sun, 13 Dec 2026 15:45:44 +0000
Message-ID: <601902.patch.16285cb04552@nixpkgs.nixlore.dev>
In-Reply-To: <601902@nixpkgs.nixlore.dev>
References: <601902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601902/commits/16285cb045528e23f07a827c6e6eb96d48bafce4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diffyml/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diffyml/package.nix b/pkgs/by-name/di/diffyml/package.nix
index 87ff039c5f80..4eb47596244d 100644
--- a/pkgs/by-name/di/diffyml/package.nix
+++ b/pkgs/by-name/di/diffyml/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "diffyml";
-  version = "1.8.3";
+  version = "1.8.5";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "szhekpisov";
     repo = "diffyml";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sIZujFk6SH+4e5iBmQkEy8gmaN9LCSU6mnrkB6FHqYo=";
+    hash = "sha256-Z+wNCEodCDDYH4AqyHcfxNUj+Ay/qkF/VPwUrdfrTEM=";
   };
 
-  vendorHash = "sha256-vjGhS7nhjXlms1ZsRG6Qy/7ategUIgwiBwk943cz9Lk=";
+  vendorHash = "sha256-i9/7BGDMvMIbVBaYM4cMUtLzK7m7ZEdsYuvOKlLzSAo=";
 
   # bench/compare and doc/gen-cli-ref are internal dev tools, not user-facing.
   excludedPackages = [
