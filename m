From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_073/100]_gnome.gnome-terminal:_3.47.99_=E2=86=92_3.48.0?=
Date: Mon, 12 Dec 2022 08:55:24 +0000
Message-ID: <205737.patch.51dbeb8d1e58@nixpkgs.nixlore.dev>
In-Reply-To: <205737@nixpkgs.nixlore.dev>
References: <205737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205737/commits/51dbeb8d1e58258b9993e17c2f04e8d99593947d
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-terminal/-/compare/3.47.99...3.48.0

Changelog-Reviewed-By: Bobby Rong <rjl931189261@126.com>
---
 pkgs/desktops/gnome/core/gnome-terminal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/core/gnome-terminal/default.nix b/pkgs/desktops/gnome/core/gnome-terminal/default.nix
index 19a73bbe0403..b1db819e1c2b 100644
--- a/pkgs/desktops/gnome/core/gnome-terminal/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-terminal/default.nix
@@ -29,14 +29,14 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-terminal";
-  version = "3.47.99";
+  version = "3.48.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "gnome-terminal";
     rev = version;
-    sha256 = "sha256-EsXVW2XxRNLchJGAJ6BGCN6KdKF2wz/p49wBhdPObgQ=";
+    sha256 = "sha256-Co0RnDprY1eJhXdOzs43nniXzpaFtBpnr13StMDw4+8=";
   };
 
   nativeBuildInputs = [
