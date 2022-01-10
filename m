From: "Jochen Kiemes" <jochen@kiemes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wg-netmanager: tabs to spaces in default.nix
Date: Mon, 10 Jan 2022 17:03:25 +0000
Message-ID: <154305.patch.ce03c72b1f6e@nixpkgs.nixlore.dev>
In-Reply-To: <154305@nixpkgs.nixlore.dev>
References: <154305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154305/commits/ce03c72b1f6e9ba2b4ccb80ce367ab67e76e7bb8
X-GitHub-Login: gin66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wg-netmanager/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
index a475745f0c52..e057d4287e71 100644
--- a/pkgs/tools/networking/wg-netmanager/default.nix
+++ b/pkgs/tools/networking/wg-netmanager/default.nix
@@ -1,5 +1,5 @@
 # Test compilation/test with:
-#	nix build -f ~/src/nixpkgs wg-netmanager
+#   nix build -f ~/src/nixpkgs wg-netmanager
 #
 # Test execution with:
 #   nix-env -f ~/src/nixpkgs -iA wg-netmanager
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "Wireguard network manager";
-	longDescription = "Wireguard network manager, written in rust, simplifies the setup of wireguard nodes, identifies short connections between nodes residing in the same subnet, identifies unreachable aka dead nodes and maintains the routes between all nodes automatically. To achieve this, wireguard network manager needs to be running on each node.";
+    longDescription = "Wireguard network manager, written in rust, simplifies the setup of wireguard nodes, identifies short connections between nodes residing in the same subnet, identifies unreachable aka dead nodes and maintains the routes between all nodes automatically. To achieve this, wireguard network manager needs to be running on each node.";
     homepage = "https://github.com/gin66/wg_netmanager";
     license = licenses.mit;
     maintainers = with maintainers; [ gin66 ];
