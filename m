From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwayland: 5.24.3 -> 5.25.0
Date: Thu, 21 Sep 2023 16:25:53 +0000
Message-ID: <256532.patch.668f2084dac4@nixpkgs.nixlore.dev>
In-Reply-To: <256532@nixpkgs.nixlore.dev>
References: <256532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256532/commits/668f2084dac4eb92f893eee46236c18e461eff2d
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/library/dwayland/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/deepin/library/dwayland/default.nix b/pkgs/desktops/deepin/library/dwayland/default.nix
index a1797344a0b0..49a498c3f194 100644
--- a/pkgs/desktops/deepin/library/dwayland/default.nix
+++ b/pkgs/desktops/deepin/library/dwayland/default.nix
@@ -2,24 +2,24 @@
 , lib
 , fetchFromGitHub
 , cmake
+, extra-cmake-modules
+, qttools
 , qtbase
 , qtwayland
 , wayland
 , wayland-protocols
-, extra-cmake-modules
 , deepin-wayland-protocols
-, qttools
 }:
 
 stdenv.mkDerivation rec {
   pname = "dwayland";
-  version = "5.24.3-deepin.1.4";
+  version = "5.25.0";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "sha256-/aWS4uvhxi9azxJWjRE+Bw+veURFO+mC8l9yypseclU=";
+    hash = "sha256-XZvL3lauVW5D3r3kybpS3SiitvwEScqgYe2h9c1DuCs=";
   };
 
   nativeBuildInputs = [
