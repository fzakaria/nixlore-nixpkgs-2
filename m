From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qscintilla: 2.13.2 -> 2.14.0
Date: Tue, 25 Jul 2023 15:57:10 +0000
Message-ID: <245408.patch.3a26bf81a446@nixpkgs.nixlore.dev>
In-Reply-To: <245408@nixpkgs.nixlore.dev>
References: <245408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245408/commits/3a26bf81a446cae22e93cbe0a494bcaca370619b
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qscintilla/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qscintilla/default.nix b/pkgs/development/libraries/qscintilla/default.nix
index 4aff530877a0..a43d098a461a 100644
--- a/pkgs/development/libraries/qscintilla/default.nix
+++ b/pkgs/development/libraries/qscintilla/default.nix
@@ -9,12 +9,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "qscintilla-qt5";
-  version = "2.13.2";
+  pname = "qscintilla";
+  version = "2.14.0";
 
   src = fetchurl {
     url = "https://www.riverbankcomputing.com/static/Downloads/QScintilla/${version}/QScintilla_src-${version}.tar.gz";
-    sha256 = "sha256-tsfl8ntR0l8J/mz4Sumn8Idq8NZdjMtVEQnm57JYhfQ=";
+    hash = "sha256-RJNTkoNAMAgExHs3hcPmIJb5GKcj1e7YpUOXZOZQf0w=";
   };
 
   sourceRoot = "QScintilla_src-${version}/src";
