From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <303897+fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "remove "the the" from mpv plugin autoload.nix"
Date: Fri, 15 Sep 2023 00:38:20 +0000
Message-ID: <255204.patch.9d9b50903f9d@nixpkgs.nixlore.dev>
In-Reply-To: <255204@nixpkgs.nixlore.dev>
References: <255204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255204/commits/9d9b50903f9da223c30b2a4450fe12ae90e4fe5b
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/autoload.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/autoload.nix b/pkgs/applications/video/mpv/scripts/autoload.nix
index c4a85c50d938..8f09070c5f4f 100644
--- a/pkgs/applications/video/mpv/scripts/autoload.nix
+++ b/pkgs/applications/video/mpv/scripts/autoload.nix
@@ -12,7 +12,7 @@ stdenvNoCC.mkDerivation rec {
   passthru.scriptName = "autoload.lua";
 
   meta = {
-    description = "This script automatically loads playlist entries before and after the currently played file";
+    description = "This script automatically loads playlist entries before and after the the currently played file";
     homepage = "https://github.com/mpv-player/mpv/blob/master/TOOLS/lua/autoload.lua";
     maintainers = [ lib.maintainers.dawidsowa ];
     license = lib.licenses.gpl2Plus;
