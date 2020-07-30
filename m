From: "Luke Gorrie" <lukego@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Update pkgs/misc/spacenav/libspnav.nix
Date: Thu, 30 Jul 2020 13:27:21 +0000
Message-ID: <94234.patch.6b4c9d57c2c5@nixpkgs.nixlore.dev>
In-Reply-To: <94234@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234/commits/6b4c9d57c2c5c6f9a5003a27846dc14b8ae58a64
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pavol Rusnak <pavol@rusnak.io>
---
 pkgs/misc/spacenav/libspnav.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/spacenav/libspnav.nix b/pkgs/misc/spacenav/libspnav.nix
index d012f8bd0ec7..bc8411eec971 100644
--- a/pkgs/misc/spacenav/libspnav.nix
+++ b/pkgs/misc/spacenav/libspnav.nix
@@ -3,11 +3,12 @@
 stdenv.mkDerivation {
   pname = "libspnav";
   version = "0.2.3";
-  src = fetchurl {
-    url = "https://github.com/FreeSpacenav/libspnav/releases/download/libspnav-0.2.3/libspnav-0.2.3.tar.gz";
-    sha256 = "14qzbzpfdb0dfscj4n0g8h8n71fcmh0ix2c7nhldlpbagyxxgr3s";
+  src = fetchFromGitHub {
+    owner = "FreeSpacenav";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "xxx";
   };
   buildInputs = [ xorg.libX11 ];
 }
 
-
