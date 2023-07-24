From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/gnome: Default qt.style to "none"
Date: Mon, 24 Jul 2023 10:22:31 +0000
Message-ID: <245166.patch.5ace915ee4d1@nixpkgs.nixlore.dev>
In-Reply-To: <245166@nixpkgs.nixlore.dev>
References: <245166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245166/commits/5ace915ee4d1948ca2f00689e2483ae6dd2208dc
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows us to follow system-wide dark preference when possible.
---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 5d950f7d7fc5..9df5b7165170 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -356,7 +356,7 @@ in
       qt = {
         enable = mkDefault true;
         platformTheme = mkDefault "gnome";
-        style = mkDefault "adwaita";
+        style = mkDefault "none";
       };
 
       networking.networkmanager.enable = mkDefault true;
