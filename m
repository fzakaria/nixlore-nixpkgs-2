From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/os-specific/linux/mwprocapture/default.nix
Date: Sat, 05 Jun 2021 23:59:43 +0000
Message-ID: <125873.patch.4efa4e923fbe@nixpkgs.nixlore.dev>
In-Reply-To: <125873@nixpkgs.nixlore.dev>
References: <125873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125873/commits/4efa4e923fbe1b0a844efd33c584c64e51b4fc6f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92d2a0ddeeb5e19e1bb3c43996bc0a18ddaf13a9)
---
 pkgs/os-specific/linux/mwprocapture/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/mwprocapture/default.nix b/pkgs/os-specific/linux/mwprocapture/default.nix
index 6aebc0dd6c8b..e97dcad43db0 100644
--- a/pkgs/os-specific/linux/mwprocapture/default.nix
+++ b/pkgs/os-specific/linux/mwprocapture/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   version = "4236";
 
   src = fetchurl {
-    url = "http://www.magewell.com/files/drivers/ProCaptureForLinux_${version}.tar.gz";
+    url = "https://www.magewell.com/files/drivers/ProCaptureForLinux_${version}.tar.gz";
     sha256 = "1mfgj84km276sq5i8dny1vqp2ycqpvgplrmpbqwnk230d0w3qs74";
   };
 
