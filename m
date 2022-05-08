From: "Dmitry Bogatov" <github-v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/tools/misc/autoconf/default.nix
Date: Sun, 08 May 2022 22:11:07 +0000
Message-ID: <172103.patch.217e27c50d84@nixpkgs.nixlore.dev>
In-Reply-To: <172103@nixpkgs.nixlore.dev>
References: <172103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172103/commits/217e27c50d845b017fb544e90b7b694aa9ccc8f7
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/misc/autoconf/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/autoconf/default.nix b/pkgs/development/tools/misc/autoconf/default.nix
index f67ebcefbc7e..8bcdafa0700b 100644
--- a/pkgs/development/tools/misc/autoconf/default.nix
+++ b/pkgs/development/tools/misc/autoconf/default.nix
@@ -22,8 +22,13 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ m4 perl texinfo ];
   buildInputs = [ m4 ];
-  postBuild = "make html";
-  postInstall = "make install-html";
+  postBuild = "
+    make html
+  ";
+
+  postInstall = "
+    make install-html
+  ";
 
   # Work around a known issue in Cygwin.  See
   # http://thread.gmane.org/gmane.comp.sysutils.autoconf.bugs/6822 for
