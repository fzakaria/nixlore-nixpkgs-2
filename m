From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update pkgs/applications/audio/indicator-sound-switcher/default.nix
Date: Thu, 25 Nov 2021 20:45:43 +0000
Message-ID: <147413.patch.6b4687595a71@nixpkgs.nixlore.dev>
In-Reply-To: <147413@nixpkgs.nixlore.dev>
References: <147413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147413/commits/6b4687595a714f24b696b170103cc4a9e4f4496d
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/indicator-sound-switcher/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/audio/indicator-sound-switcher/default.nix b/pkgs/applications/audio/indicator-sound-switcher/default.nix
index 073667122392..e3e28b70a31e 100644
--- a/pkgs/applications/audio/indicator-sound-switcher/default.nix
+++ b/pkgs/applications/audio/indicator-sound-switcher/default.nix
@@ -25,7 +25,6 @@ python3Packages.buildPythonApplication rec {
   };
 
   postPatch = ''
-    ls -lah lib
     substituteInPlace lib/indicator_sound_switcher/lib_pulseaudio.py \
       --replace "CDLL('libpulse.so.0')" "CDLL('${libpulseaudio}/lib/libpulse.so')"
   '';
