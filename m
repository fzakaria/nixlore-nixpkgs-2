From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] bluej: update meta.license
Date: Sun, 06 Mar 2022 23:21:48 +0000
Message-ID: <163077.patch.066d9fe7e626@nixpkgs.nixlore.dev>
In-Reply-To: <163077@nixpkgs.nixlore.dev>
References: <163077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163077/commits/066d9fe7e626188df475a11b63f3a962eced73f9
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace deprecated `gpl2ClasspathPlus` identifier ;
use separate license and exception ids instead
---
 pkgs/applications/editors/bluej/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/bluej/default.nix b/pkgs/applications/editors/bluej/default.nix
index 100178f7daf1..df922ed41e9e 100644
--- a/pkgs/applications/editors/bluej/default.nix
+++ b/pkgs/applications/editors/bluej/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A simple integrated development environment for Java";
     homepage = "https://www.bluej.org/";
-    license = licenses.gpl2ClasspathPlus;
+    license = with licenses; [ gpl2Plus /* WITH */ classpath-exception ];
     maintainers = [ maintainers.chvp ];
     platforms = platforms.unix;
   };
