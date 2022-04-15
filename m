From: "LeixB" <abone9999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] megam: add leixb as maintainer
Date: Fri, 15 Apr 2022 10:14:26 +0000
Message-ID: <168773.patch.d443805fe39d@nixpkgs.nixlore.dev>
In-Reply-To: <168773@nixpkgs.nixlore.dev>
References: <168773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168773/commits/d443805fe39d40e2c4bd31e3e54193f42735757b
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/megam/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/misc/megam/default.nix b/pkgs/applications/science/misc/megam/default.nix
index 458b6ae04cd4..cae0fe9b26fd 100644
--- a/pkgs/applications/science/misc/megam/default.nix
+++ b/pkgs/applications/science/misc/megam/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
     '';
     homepage = "http://www.umiacs.umd.edu/~hal/megam";
     license = "non-commercial";
-    maintainers = [ ];
+    maintainers = with maintainers; [ leixb ];
     platforms = platforms.unix;
   };
 }
