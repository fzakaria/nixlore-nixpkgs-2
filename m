From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/X11/xsettingsd/default.nix
Date: Wed, 10 Feb 2021 02:51:58 +0000
Message-ID: <112609.patch.bedff82e78b6@nixpkgs.nixlore.dev>
In-Reply-To: <112609@nixpkgs.nixlore.dev>
References: <112609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112609/commits/bedff82e78b69cb8891a7f5535c2920c0576342b
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/X11/xsettingsd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/xsettingsd/default.nix b/pkgs/tools/X11/xsettingsd/default.nix
index a0e4afb1b63c..0fe260e3db1e 100644
--- a/pkgs/tools/X11/xsettingsd/default.nix
+++ b/pkgs/tools/X11/xsettingsd/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   # we end up with symlinked unit files if we don't move them around ourselves
   postFixup = ''
-    rm -rf $out/lib/systemd
+    rm -r $out/lib/systemd
     mv $out/share/systemd $out/lib
   '';
 
