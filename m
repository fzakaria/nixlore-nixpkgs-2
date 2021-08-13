From: "efim" <efim.wool@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wireguard-go: licence update
Date: Fri, 13 Aug 2021 12:53:11 +0000
Message-ID: <133763.patch.774bf82869cc@nixpkgs.nixlore.dev>
In-Reply-To: <133763@nixpkgs.nixlore.dev>
References: <133763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133763/commits/774bf82869cc07f9b3931ac77d0a61dd262dd8ed
X-GitHub-Login: efim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.zx2c4.com/wireguard-go/tree/LICENSE
is the MIT licence
---
 pkgs/tools/networking/wireguard-go/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
index 15db9879fbf6..3fa487a7dc6d 100644
--- a/pkgs/tools/networking/wireguard-go/default.nix
+++ b/pkgs/tools/networking/wireguard-go/default.nix
@@ -24,7 +24,7 @@ buildGoPackage rec {
   meta = with lib; {
     description = "Userspace Go implementation of WireGuard";
     homepage = "https://git.zx2c4.com/wireguard-go/about/";
-    license = licenses.gpl2;
+    license = licenses.mit;
     maintainers = with maintainers; [ elseym kirelagin yegortimoshenko zx2c4 ];
   };
 }
