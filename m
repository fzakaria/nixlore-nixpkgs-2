From: "Woze Parrot" <wozeparrot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] hyprland: add a comment for future maintainers
Date: Sat, 23 Apr 2022 15:08:22 +0000
Message-ID: <169960.patch.33c35dda3f97@nixpkgs.nixlore.dev>
In-Reply-To: <169960@nixpkgs.nixlore.dev>
References: <169960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169960/commits/33c35dda3f97db8429e514f5907624d93246e384
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/hyprland/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/hyprland/default.nix b/pkgs/applications/window-managers/hyprland/default.nix
index a363ec7d28b6..cd186575561c 100644
--- a/pkgs/applications/window-managers/hyprland/default.nix
+++ b/pkgs/applications/window-managers/hyprland/default.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
   pname = "hyprland";
   version = "0.6.0beta";
 
+  # When updating Hyprland, the overridden wlroots commit must be bumped to match the commit upstream uses.
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = pname;
