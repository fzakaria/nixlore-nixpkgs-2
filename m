From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hdrmerge: fix intendation
Date: Fri, 28 Jan 2022 02:41:44 +0000
Message-ID: <157087.patch.614a2926b273@nixpkgs.nixlore.dev>
In-Reply-To: <157087@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087/commits/614a2926b27386cfa555989a705dbf3e43d8f269
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/hdrmerge/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/hdrmerge/default.nix b/pkgs/applications/graphics/hdrmerge/default.nix
index 4dfc8cd34c7b..8f518c6c69bd 100644
--- a/pkgs/applications/graphics/hdrmerge/default.nix
+++ b/pkgs/applications/graphics/hdrmerge/default.nix
@@ -63,9 +63,9 @@ mkDerivation rec {
   ];
 
   postInstallPhase = ''
-      # Make a desktop item
-      mkdir -p $out/share/icons/ $out/share/applications/
-      cp ../data/images/logo.png $out/share/icons/hdrmerge.png
+    # Make a desktop item
+    mkdir -p $out/share/icons/ $out/share/applications/
+    cp ../data/images/logo.png $out/share/icons/hdrmerge.png
   '';
 
   meta = with lib; {
