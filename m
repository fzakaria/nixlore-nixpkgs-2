From: "Erik Nolf" <enlf@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] - Set project homepage to main url.
Date: Tue, 22 Aug 2023 17:58:02 +0000
Message-ID: <250800.patch.9959053c3849@nixpkgs.nixlore.dev>
In-Reply-To: <250800@nixpkgs.nixlore.dev>
References: <250800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250800/commits/9959053c3849e3e01703638eb5976ba4f501a7ee
X-GitHub-Login: enlf-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/medicine/xmedcon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/medicine/xmedcon/default.nix b/pkgs/applications/science/medicine/xmedcon/default.nix
index aaff6bb477238..b09183f71b960 100644
--- a/pkgs/applications/science/medicine/xmedcon/default.nix
+++ b/pkgs/applications/science/medicine/xmedcon/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "An open source toolkit for medical image conversion ";
-    homepage = "https://xmedcon.sourceforge.io/Main/HomePage";
+    homepage = "https://xmedcon.sourceforge.net/";
     license = licenses.lgpl2Plus;
     maintainers = with maintainers; [ arianvp flokli ];
     platforms = platforms.darwin ++ platforms.linux;
