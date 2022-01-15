From: "Jochen Kiemes" <jochen@kiemes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] wg-netmanager: correct list of licenses
Date: Sat, 15 Jan 2022 22:07:44 +0000
Message-ID: <155149.patch.c0b18c76479a@nixpkgs.nixlore.dev>
In-Reply-To: <155149@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149/commits/c0b18c76479a1991e4eb9cd36a3cb882082e2348
X-GitHub-Login: gin66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wg-netmanager/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
index 4f66130c92df..3d45e3efdf47 100644
--- a/pkgs/tools/networking/wg-netmanager/default.nix
+++ b/pkgs/tools/networking/wg-netmanager/default.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage rec {
     description = "Wireguard network manager";
     longDescription = "Wireguard network manager, written in rust, simplifies the setup of wireguard nodes, identifies short connections between nodes residing in the same subnet, identifies unreachable aka dead nodes and maintains the routes between all nodes automatically. To achieve this, wireguard network manager needs to be running on each node.";
     homepage = "https://github.com/gin66/wg_netmanager";
-    license = licenses.mit;
+    license = [ licenses.mit licenses.asl20 licenses.bsd3 licenses.mpl20 ];
     maintainers = with maintainers; [ gin66 ];
     platforms = platforms.linux;
   };
