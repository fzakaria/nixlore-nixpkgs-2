From: "Maxine Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] networkmanager: add maxeaubrey to maintainers
Date: Wed, 21 Apr 2021 11:35:57 +0000
Message-ID: <120046.patch.6e3b8543bc06@nixpkgs.nixlore.dev>
In-Reply-To: <120046@nixpkgs.nixlore.dev>
References: <120046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120046/commits/6e3b8543bc068185cb604fd6f10e0f3c2d729cdb
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/networkmanager/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
index 63d79ba8678c..0b9a18bedea2 100644
--- a/pkgs/tools/networking/networkmanager/default.nix
+++ b/pkgs/tools/networking/networkmanager/default.nix
@@ -106,7 +106,7 @@ in stdenv.mkDerivation rec {
     homepage = "https://wiki.gnome.org/Projects/NetworkManager";
     description = "Network configuration and management tool";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ phreedom domenkozar obadz worldofpeace ];
+    maintainers = with maintainers; [ phreedom domenkozar obadz worldofpeace maxeaubrey ];
     platforms = platforms.linux;
   };
 }
