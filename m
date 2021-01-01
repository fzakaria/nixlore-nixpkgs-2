From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "nixos/gnome3: don't install epiphany default"
Date: Fri, 01 Jan 2021 09:29:15 +0000
Message-ID: <108107.patch.39cce2f144d3@nixpkgs.nixlore.dev>
In-Reply-To: <108107@nixpkgs.nixlore.dev>
References: <108107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108107/commits/39cce2f144d34ee29dbfe6de4387b7c75097bc70
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 13b192749c2312683ad5db285de66f0352b67f98, since
https://github.com/NixOS/nixpkgs/issues/98819 is now fixed.
---
 nixos/modules/services/x11/desktop-managers/gnome3.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index 68a65d77d62f..c8364cb12c44 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -409,9 +409,7 @@ in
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
