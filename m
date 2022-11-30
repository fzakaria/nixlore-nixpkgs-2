From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp: remove ? null from inputs
Date: Wed, 30 Nov 2022 13:40:22 +0000
Message-ID: <203752.patch.248a982a86f1@nixpkgs.nixlore.dev>
In-Reply-To: <203752@nixpkgs.nixlore.dev>
References: <203752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203752/commits/248a982a86f10d261e44aa3d5ac903bc89584239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 4423ca61ff17..3ce6c56d94bb 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -48,7 +48,7 @@
 , Cocoa
 , gtk-mac-integration-gtk2
 , withPython ? false
-, python2 ? null
+, python2
 }:
 
 let
