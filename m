From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] indicator-sound-switcher: etc
Date: Thu, 25 Nov 2021 20:45:42 +0000
Message-ID: <147413.patch.1e84a16ab77f@nixpkgs.nixlore.dev>
In-Reply-To: <147413@nixpkgs.nixlore.dev>
References: <147413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147413/commits/1e84a16ab77f0b85d78ad10388e0aa0aec62c6ef
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Formatting

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/audio/indicator-sound-switcher/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/indicator-sound-switcher/default.nix b/pkgs/applications/audio/indicator-sound-switcher/default.nix
index 9f6bdb76bff5..073667122392 100644
--- a/pkgs/applications/audio/indicator-sound-switcher/default.nix
+++ b/pkgs/applications/audio/indicator-sound-switcher/default.nix
@@ -57,9 +57,7 @@ python3Packages.buildPythonApplication rec {
     description = "Sound input/output selector indicator for Linux";
     homepage = "https://yktoo.com/en/software/sound-switcher-indicator/";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      alexnortung
-    ];
+    maintainers = with maintainers; [ alexnortung ];
     platforms = [ "x86_64-linux" ];
   };
 }
