From: "CreativeCactus" <CreativeCactus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix/ Style
Date: Thu, 08 Oct 2020 08:54:29 +0000
Message-ID: <100019.patch.a3bb8ff2eeb4@nixpkgs.nixlore.dev>
In-Reply-To: <100019@nixpkgs.nixlore.dev>
References: <100019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100019/commits/a3bb8ff2eeb413eadee007df3595b8d14fca745a
X-GitHub-Login: CreativeCactus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/nb/default.nix b/pkgs/tools/misc/nb/default.nix
index b82e17b5a3ef..53e1d1450674 100644
--- a/pkgs/tools/misc/nb/default.nix
+++ b/pkgs/tools/misc/nb/default.nix
@@ -15,9 +15,9 @@ in stdenv.mkDerivation {
   dontBuild = true;
 
   installPhase = ''
-    mkdir -p $out/bin ;
-    chmod +x nb ;
-    cp nb $out/bin/nb ;
+    mkdir -p $out/bin;
+    chmod +x nb;
+    cp nb $out/bin/nb;
   '';
 
   meta = with stdenv.lib; {
