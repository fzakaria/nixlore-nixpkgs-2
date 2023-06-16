From: "surfaceflinger" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jazz2: 1.9.1 -> 2.0.0
Date: Fri, 16 Jun 2023 11:52:51 +0000
Message-ID: <238081.patch.d60f097ec881@nixpkgs.nixlore.dev>
In-Reply-To: <238081@nixpkgs.nixlore.dev>
References: <238081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238081/commits/d60f097ec8811c983746f594f3c2ed3cda09598f
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/jazz2/game.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/jazz2/game.nix b/pkgs/games/jazz2/game.nix
index ec7f11d8f76c..d29d1342fd92 100644
--- a/pkgs/games/jazz2/game.nix
+++ b/pkgs/games/jazz2/game.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "jazz2";
-  version = "1.9.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "deathkiller";
     repo = "jazz2-native";
     rev = version;
-    sha256 = "75CGpFEdk+vFrlGC20Ciniw6CHBmP43TsCQmb4r70DI=";
+    sha256 = "IJhMxnOUam6MdT5f0JBThf/sV4WxA++gpBMB2cGqJ14=";
   };
 
   patches = [ ./nocontent.patch ];
