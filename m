From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] xfce.xfce4-panel: 4.18.2 -> 4.18.3
Date: Wed, 29 Mar 2023 02:33:59 +0000
Message-ID: <223671.patch.a9eaebb6c251@nixpkgs.nixlore.dev>
In-Reply-To: <223671@nixpkgs.nixlore.dev>
References: <223671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223671/commits/a9eaebb6c2512f57fe0993281a202d9e1f8019e3
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/xfce4-panel/-/compare/xfce4-panel-4.18.2...xfce4-panel-4.18.3
---
 pkgs/desktops/xfce/core/xfce4-panel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-panel/default.nix b/pkgs/desktops/xfce/core/xfce4-panel/default.nix
index c5489cc88022..ee46950b2e01 100644
--- a/pkgs/desktops/xfce/core/xfce4-panel/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-panel/default.nix
@@ -16,9 +16,9 @@
 mkXfceDerivation {
   category = "xfce";
   pname = "xfce4-panel";
-  version = "4.18.2";
+  version = "4.18.3";
 
-  sha256 = "sha256-kqc+5pClmAPEkyNWKj4uPgwFFKBDWrwFHqRDWjYrwa4=";
+  sha256 = "sha256-NSy0MTphzGth0w+Kn93hWvsjLw6qR8SqjYYc1Z2SWIs=";
 
   nativeBuildInputs = [
     gobject-introspection
