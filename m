From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/32] nixos/cinnamon: install xed-editor
Date: Mon, 18 Jul 2022 07:49:34 +0000
Message-ID: <181918.patch.1abe15cfa5a8@nixpkgs.nixlore.dev>
In-Reply-To: <181918@nixpkgs.nixlore.dev>
References: <181918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181918/commits/1abe15cfa5a8f720b7cc4e44d470e57023e13eb1
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xed is not the editor you want in Nixpkgs but a x86 encoder decoder.
---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 705dbec5e742..8ca5f760fd11 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -205,7 +205,7 @@ in
         # cinnamon xapps
         xviewer
         xreader
-        xed
+        xed-editor
         xplayer
         pix
 
