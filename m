From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Revert "nixos/gnome3: don't install epiphany default"
Date: Wed, 30 Dec 2020 18:06:04 +0000
Message-ID: <107981.patch.5e032392512b@nixpkgs.nixlore.dev>
In-Reply-To: <107981@nixpkgs.nixlore.dev>
References: <107981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107981/commits/5e032392512b24f93082e6e3311607d68b8b8173
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 13b192749c2312683ad5db285de66f0352b67f98, since
https://github.com/NixOS/nixpkgs/issues/98819 is now fixed.

(cherry picked from commit 39cce2f144d34ee29dbfe6de4387b7c75097bc70)
---
 nixos/modules/services/x11/desktop-managers/gnome3.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index 9dfac56c7fea..9e6e54517d3c 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -402,9 +402,7 @@ in
         baobab
         cheese
         eog
-        /* Not in good standing on nixos:
-         * https://github.com/NixOS/nixpkgs/issues/98819
-        /* epiphany */
+        epiphany
         gedit
         gnome-calculator
         gnome-calendar
