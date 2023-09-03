From: "Erik Nolf" <enlf@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xmedcon: update project homepage
Date: Sun, 03 Sep 2023 19:52:18 +0000
Message-ID: <253169.patch.1375f052e426@nixpkgs.nixlore.dev>
In-Reply-To: <253169@nixpkgs.nixlore.dev>
References: <253169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253169/commits/1375f052e426e683939b775968a55e23cf046783
X-GitHub-Login: flokli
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
