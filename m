From: "Luke Gorrie" <lukego@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Update pkgs/misc/spacenav/spacenavd.nix
Date: Thu, 30 Jul 2020 13:27:20 +0000
Message-ID: <94234.patch.5b42b766658e@nixpkgs.nixlore.dev>
In-Reply-To: <94234@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234/commits/5b42b766658ecd0d70706fb8dfbe1d65f487bc9b
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pavol Rusnak <pavol@rusnak.io>
---
 pkgs/misc/spacenav/spacenavd.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/spacenav/spacenavd.nix b/pkgs/misc/spacenav/spacenavd.nix
index 26f4d3e064aa..941670a8a24a 100644
--- a/pkgs/misc/spacenav/spacenavd.nix
+++ b/pkgs/misc/spacenav/spacenavd.nix
@@ -3,11 +3,11 @@
 stdenv.mkDerivation {
   pname = "spacenavd";
   version = "0.7.1";
-  src = fetchurl {
-    url = "https://github.com/FreeSpacenav/spacenavd/releases/download/v0.7.1/spacenavd-0.7.1.tar.gz";
-    sha256 = "0awxa90rqmpvwa04fy1wz0hq0cq4c579h5hgmjdwgavxhjdy2rlj";
-  };
+  src = fetchFromGitHub {
+    owner = "FreeSpacenav";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "xxx";
   buildInputs = [ xorg.libX11 ];
 }
 
-
