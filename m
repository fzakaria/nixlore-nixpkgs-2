From: "HaxSam" <haxsam@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] ani-cli: remove trailing whitespace 2.0
Date: Sat, 06 May 2023 09:08:03 +0000
Message-ID: <230301.patch.61e11470f300@nixpkgs.nixlore.dev>
In-Reply-To: <230301@nixpkgs.nixlore.dev>
References: <230301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230301/commits/61e11470f300790d6e44252a97b761fc09668581
X-GitHub-Login: HaxSam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/ani-cli/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
index 1bd26bdc1d93..93433bb05a4d 100644
--- a/pkgs/applications/video/ani-cli/default.nix
+++ b/pkgs/applications/video/ani-cli/default.nix
@@ -31,15 +31,15 @@ stdenvNoCC.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
   runtimeDependencies = [ gnugrep gnused curl fzf ffmpeg aria2 ]
-		++ lib.optional (player == "mpv")
-		++ lib.optional (player == "vlc") vlc
-		++ lib.optional (player == "iina") iina
-		++ lib.optional chromecastSupport catt
-		++ lib.optional sync syncplay;
+    ++ lib.optional (player == "mpv")
+    ++ lib.optional (player == "vlc") vlc
+    ++ lib.optional (player == "iina") iina
+    ++ lib.optional chromecastSupport catt
+    ++ lib.optional sync syncplay;
 
   installPhase = ''
-		runHook preInstall
-    
+    runHook preInstall
+
     install -Dm755 ani-cli $out/bin/ani-cli
 
     wrapProgram $out/bin/ani-cli \
