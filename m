From: "Peter Lacey-Bordeaux" <placeybordeaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-desktop: 1.0.233 -> 1.0.241
Date: Sun, 06 Sep 2020 19:23:44 +0000
Message-ID: <97309.patch.a634d700f15a@nixpkgs.nixlore.dev>
In-Reply-To: <97309@nixpkgs.nixlore.dev>
References: <97309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97309/commits/a634d700f15ad4c3f3412a1682179b891315e215
X-GitHub-Login: placeybordeaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/joplin-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/joplin-desktop/default.nix b/pkgs/applications/misc/joplin-desktop/default.nix
index 656cc6f69b95..f3a0d4ae9ae5 100644
--- a/pkgs/applications/misc/joplin-desktop/default.nix
+++ b/pkgs/applications/misc/joplin-desktop/default.nix
@@ -2,12 +2,12 @@
 
 let
   pname = "joplin-desktop";
-  version = "1.0.233";
+  version = "1.0.241";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://github.com/laurent22/joplin/releases/download/v${version}/Joplin-${version}.AppImage";
-    sha256 = "1fmk56b9b70ly1r471mhppr8fz1wm2gpxji1v760ynha8fqy7qg1";
+    sha256 = "0q0vwjch6m0n461x4llhidkqvy492dqnk8q1al8gnfz2grav6537";
   };
 
   appimageContents = appimageTools.extractType2 {
