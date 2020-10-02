From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix
Date: Fri, 02 Oct 2020 01:02:42 +0000
Message-ID: <99346.patch.1e4568dde9f9@nixpkgs.nixlore.dev>
In-Reply-To: <99346@nixpkgs.nixlore.dev>
References: <99346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99346/commits/1e4568dde9f9dcadf578403a5492cf4b04ba10d5
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vlc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index c1ca64211167..58df85332ea0 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   version = "3.0.11.1";
 
   src = fetchurl {
-    url = "http://get.videolan.org/vlc/${version}/${pname}-${version}.tar.xz";
+    url = "http://get.videolan.org/vlc/${version}/vlc-${version}.tar.xz";
     sha256 = "1f46h0hv7fk35zg4iczlp7ib7h2jmh8m4r5klw3g2558ib9134qq";
   };
 
