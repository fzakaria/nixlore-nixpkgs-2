From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.mousepad: 0.4.2 -> 0.5.1
Date: Mon, 28 Dec 2020 07:17:45 +0000
Message-ID: <107779.patch.612c925d6c6b@nixpkgs.nixlore.dev>
In-Reply-To: <107779@nixpkgs.nixlore.dev>
References: <107779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107779/commits/612c925d6c6b04a8871c37743e51e452b165bb6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/applications/mousepad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/mousepad/default.nix b/pkgs/desktops/xfce/applications/mousepad/default.nix
index 3c84f5558a11..90308c994998 100644
--- a/pkgs/desktops/xfce/applications/mousepad/default.nix
+++ b/pkgs/desktops/xfce/applications/mousepad/default.nix
@@ -3,10 +3,10 @@
 mkXfceDerivation {
   category = "apps";
   pname = "mousepad";
-  version = "0.4.2";
+  version = "0.5.1";
   odd-unstable = false;
 
-  sha256 = "0a35vaq4l0d8vzw7hqpvbgkr3wj1sqr2zvj7bc5z4ikz2cppqj7p";
+  sha256 = "EAQnG+uy73HMY2l2zemb2oa8S8G7KpA/N1DKFGflKcQ=";
 
   nativeBuildInputs = [ exo ];
   buildInputs = [ glib gtk3 gtksourceview3 xfconf ];
