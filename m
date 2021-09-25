From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] imagej: 150 -> 153
Date: Sat, 25 Sep 2021 21:37:12 +0000
Message-ID: <139481.patch.ce711cc113de@nixpkgs.nixlore.dev>
In-Reply-To: <139481@nixpkgs.nixlore.dev>
References: <139481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139481/commits/ce711cc113de9518b0201cbebd6b586835264a68
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 796ae067c4b6348e900c1384ef3759dc90fef01c)
---
 pkgs/applications/graphics/imagej/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/imagej/default.nix b/pkgs/applications/graphics/imagej/default.nix
index ac1ea9560ae2..0dbc2d5d4e14 100644
--- a/pkgs/applications/graphics/imagej/default.nix
+++ b/pkgs/applications/graphics/imagej/default.nix
@@ -15,11 +15,11 @@ let
   };
 in stdenv.mkDerivation rec {
   pname = "imagej";
-  version = "150";
+  version = "153";
 
   src = fetchurl {
     url = "https://wsr.imagej.net/distros/cross-platform/ij${version}.zip";
-    sha256 = "97aba6fc5eb908f5160243aebcdc4965726693cb1353d9c0d71b8f5dd832cb7b";
+    sha256 = "sha256-MGuUdUDuW3s/yGC68rHr6xxzmYScUjdXRawDpc1UQqw=";
   };
   nativeBuildInputs = [ copyDesktopItems makeWrapper unzip ];
   desktopItems = lib.optionals stdenv.isLinux [
