From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/30] nixos/cinnamon: install mint-l by default
Date: Thu, 01 Jun 2023 11:03:14 +0000
Message-ID: <235371.patch.bc559b4ca3bf@nixpkgs.nixlore.dev>
In-Reply-To: <235371@nixpkgs.nixlore.dev>
References: <235371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235371/commits/bc559b4ca3bfbcc161cd484859a3c5651be1b710
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is part of Linux Mint 21.2.
---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index dbcfb25b2603..f736daa295c7 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -178,6 +178,8 @@ in
         nixos-artwork.wallpapers.simple-dark-gray
         mint-artwork
         mint-cursor-themes
+        mint-l-icons
+        mint-l-theme
         mint-themes
         mint-x-icons
         mint-y-icons
