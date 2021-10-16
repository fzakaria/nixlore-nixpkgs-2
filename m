From: =?utf-8?q?Yannik_R=C3=B6del?= <hey@yannik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ipe: run nixpkgs-format
Date: Sat, 16 Oct 2021 13:46:35 +0000
Message-ID: <141879.patch.73600239aa66@nixpkgs.nixlore.dev>
In-Reply-To: <141879@nixpkgs.nixlore.dev>
References: <141879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141879/commits/73600239aa66e7f098fa73dafd8d5c30d9d0d4c1
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/ipe/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/ipe/default.nix b/pkgs/applications/graphics/ipe/default.nix
index cb5ea29a7f9d..b6b36e7e0027 100644
--- a/pkgs/applications/graphics/ipe/default.nix
+++ b/pkgs/applications/graphics/ipe/default.nix
@@ -44,11 +44,11 @@ mkDerivation rec {
     zlib
   ];
 
-  IPEPREFIX=placeholder "out";
-  URWFONTDIR="${texlive}/texmf-dist/fonts/type1/urw/";
+  IPEPREFIX = placeholder "out";
+  URWFONTDIR = "${texlive}/texmf-dist/fonts/type1/urw/";
   LUA_PACKAGE = "lua";
 
-  qtWrapperArgs = [ "--prefix PATH : ${texlive}/bin"  ];
+  qtWrapperArgs = [ "--prefix PATH : ${texlive}/bin" ];
 
   enableParallelBuilding = true;
 
@@ -76,7 +76,7 @@ mkDerivation rec {
 
   meta = with lib; {
     description = "An editor for drawing figures";
-    homepage = "http://ipe.otfried.org";  # https not available
+    homepage = "http://ipe.otfried.org"; # https not available
     license = licenses.gpl3Plus;
     longDescription = ''
       Ipe is an extensible drawing editor for creating figures in PDF and Postscript format.
