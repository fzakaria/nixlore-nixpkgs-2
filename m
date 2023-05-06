From: "HaxSam" <haxsam@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] ani-cli: removed whitespace
Date: Sat, 06 May 2023 09:08:01 +0000
Message-ID: <230301.patch.76b0159d9321@nixpkgs.nixlore.dev>
In-Reply-To: <230301@nixpkgs.nixlore.dev>
References: <230301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230301/commits/76b0159d93211e12825b2f9cadf8291dca11c1ac
X-GitHub-Login: HaxSam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/ani-cli/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
index b0db85aac4a8..87face6562a1 100644
--- a/pkgs/applications/video/ani-cli/default.nix
+++ b/pkgs/applications/video/ani-cli/default.nix
@@ -31,11 +31,11 @@ stdenvNoCC.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
   runtimeDependencies = [ gnugrep gnused curl fzf ffmpeg aria2 ]
-                          ++ lib.optional (player == "mpv") mpv
-                          ++ lib.optional (player == "vlc") vlc
-                          ++ lib.optional (player == "iina") iina
-                          ++ lib.optional chromecastSupport catt
-                          ++ lib.optional sync syncplay;
+    ++ lib.optional (player == "mpv")
+    ++ lib.optional (player == "vlc") vlc 
+    ++ lib.optional (player == "iina") iina
+    ++ lib.optional chromecastSupport catt
+    ++ lib.optional sync syncplay;
 
   installPhase = ''
     runHook preInstall
