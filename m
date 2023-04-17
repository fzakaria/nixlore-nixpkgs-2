From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] nixos/qtile: fix manual build
Date: Mon, 17 Apr 2023 15:50:48 +0000
Message-ID: <226665.patch.7c3e04ed3eaa@nixpkgs.nixlore.dev>
In-Reply-To: <226665@nixpkgs.nixlore.dev>
References: <226665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226665/commits/7c3e04ed3eaa8f21cc9ebc86f9c9b44c44a7fdb8
X-GitHub-Login: PhilippWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 858acb7bfce270d5e9d1046819d4f07fda843603)
---
 nixos/modules/services/x11/window-managers/qtile.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
index cc24522970f3..b07fd8a90428 100644
--- a/nixos/modules/services/x11/window-managers/qtile.nix
+++ b/nixos/modules/services/x11/window-managers/qtile.nix
@@ -27,8 +27,7 @@ in
       type = types.enum [ "x11" "wayland" ];
       default = "x11";
       description = lib.mdDoc ''
-          Backend to use in qtile:
-          <option>x11</option> or <option>wayland</option>.
+          Backend to use in qtile: `x11` or `wayland`.
       '';
     };
 
