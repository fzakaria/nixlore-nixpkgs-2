From: "Alexander Demetz" <demetz.alexander@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlandPlugins.hyprtasking: 0-unstable-2026-09-20 -> 0-unstable-2026-12-01
Date: Sat, 12 Dec 2026 19:08:25 +0000
Message-ID: <601483.patch.fb6c6b9695cd@nixpkgs.nixlore.dev>
In-Reply-To: <601483@nixpkgs.nixlore.dev>
References: <601483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601483/commits/fb6c6b9695cdde1572003de0c16fae08b6663030
X-GitHub-Login: Mekronix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/hyprwm/hyprland-plugins/hyprtasking.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprtasking.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprtasking.nix
index 8d1eb80e7dc3..b20e026ad0b7 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprtasking.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprtasking.nix
@@ -8,13 +8,13 @@
 }:
 mkHyprlandPlugin (finalAttrs: {
   pluginName = "hyprtasking";
-  version = "0-unstable-2026-09-20";
+  version = "0-unstable-2026-12-01";
 
   src = fetchFromGitHub {
     owner = "raybbian";
     repo = "hyprtasking";
-    rev = "12d1c68c5b9cc6ca169403cf4fde067fd78bbf62";
-    hash = "sha256-2K6YGGahYJVepvoUkKjHHW1Yr0izKwyoN30CDwoZYNw=";
+    rev = "ad97f082d661f521f783749c50caad9e2509f9d8";
+    hash = "sha256-Wmby6ZVAKaYbJU1m1ADIjKKcPcGl8fYTtaWuNHtaGRw=";
   };
 
   nativeBuildInputs = [
