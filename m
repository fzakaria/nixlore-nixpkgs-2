From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlint: 3.7.3 -> 3.7.4
Date: Sun, 13 Dec 2026 18:22:44 +0000
Message-ID: <601960.patch.348e68137bd0@nixpkgs.nixlore.dev>
In-Reply-To: <601960@nixpkgs.nixlore.dev>
References: <601960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601960/commits/348e68137bd09c706e34229f2ead3fe255693216
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zl/zlint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zl/zlint/package.nix b/pkgs/by-name/zl/zlint/package.nix
index 35288ef41fd6..3de34dbf09e4 100644
--- a/pkgs/by-name/zl/zlint/package.nix
+++ b/pkgs/by-name/zl/zlint/package.nix
@@ -7,18 +7,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "zlint";
-  version = "3.7.3";
+  version = "3.7.4";
 
   src = fetchFromGitHub {
     owner = "zmap";
     repo = "zlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sTHkJEFZBJWiEwFVp/2O6DlE/kegDMrn3pACeJ+mnS8=";
+    hash = "sha256-rnQGaEvHwTw6GZnbBn51wch5dT/YMRCGFipBbv/hmRo=";
   };
 
   modRoot = "v3";
 
-  vendorHash = "sha256-WxaN5nr9TG0jVKd7SE+iqVZiTPQxcseUHudwkM6fd+M=";
+  vendorHash = "sha256-/N4RjiyTwi501NX/gkPevsgLc6TQoCywfyxF7wMMDuQ=";
 
   excludedPackages = [
     "cmd/genTestCerts"
