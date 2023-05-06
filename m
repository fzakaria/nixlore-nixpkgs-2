From: "HaxSam" <haxsam@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] ani-cli: added mpv back
Date: Sat, 06 May 2023 09:08:04 +0000
Message-ID: <230301.patch.d50b47d2579d@nixpkgs.nixlore.dev>
In-Reply-To: <230301@nixpkgs.nixlore.dev>
References: <230301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230301/commits/d50b47d2579d6729812c4b4bae85de983704ddec
X-GitHub-Login: HaxSam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/ani-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
index 93433bb05a4d..2a25ef28f163 100644
--- a/pkgs/applications/video/ani-cli/default.nix
+++ b/pkgs/applications/video/ani-cli/default.nix
@@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
   runtimeDependencies = [ gnugrep gnused curl fzf ffmpeg aria2 ]
-    ++ lib.optional (player == "mpv")
+    ++ lib.optional (player == "mpv") mpv
     ++ lib.optional (player == "vlc") vlc
     ++ lib.optional (player == "iina") iina
     ++ lib.optional chromecastSupport catt
