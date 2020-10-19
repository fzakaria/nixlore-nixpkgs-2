From: "Lachlan Deck" <lachlan.deck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plantuml: 1.2020.16 -> 1.2020.19
Date: Mon, 19 Oct 2020 18:33:49 +0000
Message-ID: <101084.patch.293e252e54b1@nixpkgs.nixlore.dev>
In-Reply-To: <101084@nixpkgs.nixlore.dev>
References: <101084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101084/commits/293e252e54b172e6335175e63f2935cb6c80f36b
X-GitHub-Login: ldeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/plantuml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/plantuml/default.nix b/pkgs/tools/misc/plantuml/default.nix
index 8689e6467fb4..12b7dda0df1a 100644
--- a/pkgs/tools/misc/plantuml/default.nix
+++ b/pkgs/tools/misc/plantuml/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, makeWrapper, jre, graphviz }:
 
 stdenv.mkDerivation rec {
-  version = "1.2020.16";
+  version = "1.2020.19";
   pname = "plantuml";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/plantuml/${version}/plantuml.${version}.jar";
-    sha256 = "0k9dligb0b2kc8rl9k5wp9sh8z1kb8g97v5pfiiwa321lp8y6wpp";
+    sha256 = "0lb0gxww7fgbwazfj1z533crryvcgb5vdprpy8j9p6h6x929qaqi";
   };
 
   nativeBuildInputs = [ makeWrapper ];
