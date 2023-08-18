From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cava: add pipewire support
Date: Fri, 18 Aug 2023 20:19:37 +0000
Message-ID: <250025.patch.dcf6350f6438@nixpkgs.nixlore.dev>
In-Reply-To: <250025@nixpkgs.nixlore.dev>
References: <250025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250025/commits/dcf6350f643845eab0d90499c0680ae10f01eb97
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cava/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/cava/default.nix b/pkgs/applications/audio/cava/default.nix
index 87d1b3ba9d8b..4d199875232b 100644
--- a/pkgs/applications/audio/cava/default.nix
+++ b/pkgs/applications/audio/cava/default.nix
@@ -7,6 +7,7 @@
 , iniparser
 , libpulseaudio
 , ncurses
+, pipewire
 , pkgconf
 }:
 
@@ -27,6 +28,7 @@ stdenv.mkDerivation rec {
     libpulseaudio
     ncurses
     iniparser
+    pipewire
   ];
 
   nativeBuildInputs = [
