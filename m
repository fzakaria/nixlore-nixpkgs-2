From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/kde/kirigami-gallery.nix
Date: Thu, 21 Jul 2022 13:27:27 +0000
Message-ID: <182339.patch.e64d11fe8fd7@nixpkgs.nixlore.dev>
In-Reply-To: <182339@nixpkgs.nixlore.dev>
References: <182339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182339/commits/e64d11fe8fd7eb6177437378eeacc8a885017831
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ivv <41924494+IvarWithoutBones@users.noreply.github.com>
---
 pkgs/applications/kde/kirigami-gallery.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/kirigami-gallery.nix b/pkgs/applications/kde/kirigami-gallery.nix
index 5365a00919aa..f012188ed992 100644
--- a/pkgs/applications/kde/kirigami-gallery.nix
+++ b/pkgs/applications/kde/kirigami-gallery.nix
@@ -26,6 +26,6 @@ mkDerivation rec {
     description = "View examples of Kirigami components";
     license = licenses.lgpl2;
     maintainers = with maintainers; [ shadowrz ];
-    broken = lib.versionOlder qtbase.version "5.15";
+    broken = versionOlder qtbase.version "5.15";
   };
 }
