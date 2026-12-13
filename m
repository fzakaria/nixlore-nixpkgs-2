From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdrdao: 1.2.6 -> 1.3.0
Date: Sun, 13 Dec 2026 01:01:00 +0000
Message-ID: <601622.patch.41ba7be9f96c@nixpkgs.nixlore.dev>
In-Reply-To: <601622@nixpkgs.nixlore.dev>
References: <601622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601622/commits/41ba7be9f96c2bb91b9506e471a86063afd90ad2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdrdao/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cd/cdrdao/package.nix b/pkgs/by-name/cd/cdrdao/package.nix
index 7267728d18ab..404b964d2248 100644
--- a/pkgs/by-name/cd/cdrdao/package.nix
+++ b/pkgs/by-name/cd/cdrdao/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdrdao";
-  version = "1.2.6";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "cdrdao";
     repo = "cdrdao";
     tag = "rel_${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-XEaJsv3c/xPO6jclJBbTopOnYamIOlumD2B+hJZraEE=";
+    hash = "sha256-INhHORaI9EEoGgo8edNSFf5rmAHep/AqIgmp8/Up+PA=";
   };
 
   makeFlags = [
