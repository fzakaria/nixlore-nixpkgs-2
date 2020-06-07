From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/pantheon: install nixos wallpaper
Date: Sun, 07 Jun 2020 18:51:02 +0000
Message-ID: <89763.patch.b2bd93768cba@nixpkgs.nixlore.dev>
In-Reply-To: <89763@nixpkgs.nixlore.dev>
References: <89763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89763/commits/b2bd93768cba4c37f153090b7fa02dae05a25828
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes  #86146

(cherry picked from commit 5100e4f250833d42dffd9c55e3fda82303b606fd)
---
 nixos/modules/services/x11/desktop-managers/pantheon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
index 944f6aa0f5a3..9fc458d849db 100644
--- a/nixos/modules/services/x11/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/x11/desktop-managers/pantheon.nix
@@ -180,6 +180,7 @@ in
         gtk3.out
         hicolor-icon-theme
         lightlocker
+        nixos-artwork.wallpapers.simple-dark-gray
         onboard
         qgnomeplatform
         shared-mime-info
