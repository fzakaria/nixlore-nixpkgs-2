From: =?utf-8?q?Th=C3=A9ophile_Cailliau?= <theophile.cailliau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-mac-integration: 2.1.3 -> 3.0.1
Date: Thu, 19 Aug 2021 19:50:57 +0000
Message-ID: <134860.patch.e0c2ef481c7c@nixpkgs.nixlore.dev>
In-Reply-To: <134860@nixpkgs.nixlore.dev>
References: <134860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134860/commits/e0c2ef481c7c4c16ac17aff4f0a5ce50af70fcf5
X-GitHub-Login: tjbcg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the package to be built on Big Sur (a fix was issued upstream 7 months ago). In particular, this fixes zathura on macOS.
---
 pkgs/development/libraries/gtk-mac-integration/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gtk-mac-integration/default.nix b/pkgs/development/libraries/gtk-mac-integration/default.nix
index f244a97edf24..f9d41916ecd6 100644
--- a/pkgs/development/libraries/gtk-mac-integration/default.nix
+++ b/pkgs/development/libraries/gtk-mac-integration/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   pname = "gtk-mac-integration";
-  version = "2.1.3";
+  version = "3.0.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = pname;
     rev = "${pname}-${version}";
-    sha256 = "1w0agv4r0daklv5d2f3l0c10krravjq8bj9hsdsrpka48dbnqmap";
+    sha256 = "0sc0m3p8r5xfh5i4d7dg72kfixx9yi4f800y43bszyr88y52jkga";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config gtk-doc gobject-introspection ];
