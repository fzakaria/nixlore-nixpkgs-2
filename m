From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-gerbil: 1.6.0 -> 1.6.1
Date: Sun, 13 Dec 2026 10:42:14 +0000
Message-ID: <601789.patch.6926e3ab2994@nixpkgs.nixlore.dev>
In-Reply-To: <601789@nixpkgs.nixlore.dev>
References: <601789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601789/commits/6926e3ab2994106596d73113fd220d75c851f1b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0e38356349baa7cf040dfc2937a3a943f12d194d)
---
 pkgs/by-name/fo/fosrl-gerbil/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-gerbil/package.nix b/pkgs/by-name/fo/fosrl-gerbil/package.nix
index e8bc06eb59ed..ec8f2154a05d 100644
--- a/pkgs/by-name/fo/fosrl-gerbil/package.nix
+++ b/pkgs/by-name/fo/fosrl-gerbil/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gerbil";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "gerbil";
     tag = finalAttrs.version;
-    hash = "sha256-62ISLFBx49feyOV3XQxEh9TYf7oSsKCnFz2s9aOBQ78=";
+    hash = "sha256-y8XxPQ4n+J4INTppQzBvLh0uMIkylYSxy073alycZss=";
   };
 
-  vendorHash = "sha256-KZ0PKdfQ1sKKzurGue6Pc8H5ANnfkB87GEEDDAWwgBE=";
+  vendorHash = "sha256-1k5x7upLCi5u7ss7qmwLHTK942Q45Lbyy4zlx5F844Q=";
 
   # patch out the /usr/sbin/iptables
   postPatch = ''
