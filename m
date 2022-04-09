From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mame: use lua 5.3
Date: Sat, 09 Apr 2022 10:33:28 +0000
Message-ID: <167978.patch.605ba3fa7b52@nixpkgs.nixlore.dev>
In-Reply-To: <167978@nixpkgs.nixlore.dev>
References: <167978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167978/commits/605ba3fa7b52c48af2e2588eac1c708b6f18cdad
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/mame/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
index 40ac402627e0..a024433e3edf 100644
--- a/pkgs/applications/emulators/mame/default.nix
+++ b/pkgs/applications/emulators/mame/default.nix
@@ -14,7 +14,7 @@
 , libpulseaudio
 , libXi
 , libXinerama
-, lua5
+, lua5_3
 , makeDesktopItem
 , makeWrapper
 , pkg-config
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
     expat
     zlib
     flac
-    lua5
+    lua5_3
     portmidi
     portaudio
     utf8proc
