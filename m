From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wifi-qr: 0.4 -> 0.5
Date: Sun, 13 Dec 2026 21:04:45 +0000
Message-ID: <602038.patch.f4795e61e6f2@nixpkgs.nixlore.dev>
In-Reply-To: <602038@nixpkgs.nixlore.dev>
References: <602038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602038/commits/f4795e61e6f2f40051c3aaec377bf81cd44c4bde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wifi-qr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wifi-qr/package.nix b/pkgs/by-name/wi/wifi-qr/package.nix
index 467164e48321..2af7bd04693c 100644
--- a/pkgs/by-name/wi/wifi-qr/package.nix
+++ b/pkgs/by-name/wi/wifi-qr/package.nix
@@ -19,7 +19,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "wifi-qr";
-  version = "0.4";
+  version = "0.5";
 
   outputs = [
     "out"
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "kokoye2007";
     repo = "wifi-qr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tE+9bFDgiFS1Jj+AAwTMKjMh5wS5/gkRSQaCBR/riYQ=";
+    hash = "sha256-lwQWAPoS+NWCXrG40yjNsp90TiGFp9fJiszV2iaykRQ=";
   };
 
   buildInputs = [
