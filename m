From: "Sebastian Graf" <sebastian.graf@kit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alttab: Clarify license to GPLv3-or-later
Date: Mon, 15 Mar 2021 11:29:34 +0000
Message-ID: <116405.patch.a8fe53907d0e@nixpkgs.nixlore.dev>
In-Reply-To: <116405@nixpkgs.nixlore.dev>
References: <116405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116405/commits/a8fe53907d0e90d1b9196dfade1c18c0e5da7635
X-GitHub-Login: sgraf812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/alttab/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/alttab/default.nix b/pkgs/tools/X11/alttab/default.nix
index 34c17a7b5180..ecafd25bf7df 100644
--- a/pkgs/tools/X11/alttab/default.nix
+++ b/pkgs/tools/X11/alttab/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://github.com/sagb/alttab";
     description = "X11 window switcher designed for minimalistic window managers or standalone X11 session";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     platforms = platforms.all;
     maintainers = [ maintainers.sgraf ];
   };
