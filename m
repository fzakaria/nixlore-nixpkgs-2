From: "Alexander Shpilkin" <ashpilkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] facetimehd-calibration: add alexshpilkin as maintainer
Date: Sat, 07 May 2022 08:32:18 +0000
Message-ID: <171927.patch.1532844bcfc5@nixpkgs.nixlore.dev>
In-Reply-To: <171927@nixpkgs.nixlore.dev>
References: <171927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171927/commits/1532844bcfc507b81a92104321aa11bfc7cab486
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/firmware/facetimehd-calibration/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/firmware/facetimehd-calibration/default.nix b/pkgs/os-specific/linux/firmware/facetimehd-calibration/default.nix
index 5152b3dfe714..86a3924c0e28 100644
--- a/pkgs/os-specific/linux/firmware/facetimehd-calibration/default.nix
+++ b/pkgs/os-specific/linux/firmware/facetimehd-calibration/default.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
     description = "facetimehd calibration";
     homepage = "https://support.apple.com/kb/DL1837";
     license = licenses.unfree;
-    maintainers = with maintainers; [ womfoo grahamc ];
+    maintainers = with maintainers; [ alexshpilkin womfoo grahamc ];
     platforms = [ "i686-linux" "x86_64-linux" ];
   };
 
