From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yacreader: 9.8.2 -> 9.9.1
Date: Mon, 05 Sep 2022 07:20:24 +0000
Message-ID: <189818.patch.d5d441d2c7d1@nixpkgs.nixlore.dev>
In-Reply-To: <189818@nixpkgs.nixlore.dev>
References: <189818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189818/commits/d5d441d2c7d18a3582d4bdc076411ed957008d19
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/yacreader/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/yacreader/default.nix b/pkgs/applications/graphics/yacreader/default.nix
index 0a25889c2dcd..990e279c5901 100644
--- a/pkgs/applications/graphics/yacreader/default.nix
+++ b/pkgs/applications/graphics/yacreader/default.nix
@@ -1,22 +1,22 @@
 { mkDerivation, lib, fetchFromGitHub, qmake, poppler, pkg-config, libunarr
-, libGLU, qtdeclarative, qtgraphicaleffects, qtmultimedia, qtquickcontrols
+, libGLU, qtdeclarative, qtgraphicaleffects, qtmultimedia, qtquickcontrols2
 , qtscript
 }:
 
 mkDerivation rec {
   pname = "yacreader";
-  version = "9.8.2";
+  version = "9.9.1";
 
   src = fetchFromGitHub {
     owner = "YACReader";
     repo = pname;
     rev = version;
-    sha256 = "sha256-Xvf0xXtMs3x1fPgAvS4GJXrZgDZWhzIgrOF4yECr7/g=";
+    sha256 = "sha256-D+ZmFMg9ZixZNUAMjPHwz7gcwKjG49lm5hTEqftbIrY=";
   };
 
   nativeBuildInputs = [ qmake pkg-config ];
   buildInputs = [ poppler libunarr libGLU qtmultimedia qtscript ];
-  propagatedBuildInputs = [ qtquickcontrols qtgraphicaleffects qtdeclarative ];
+  propagatedBuildInputs = [ qtquickcontrols2 qtgraphicaleffects qtdeclarative ];
 
   meta = {
     description = "A comic reader for cross-platform reading and managing your digital comic collection";
