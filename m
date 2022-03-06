From: "Alex Chalk" <contact@alexchalk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strawberry: add libgpod
Date: Sun, 06 Mar 2022 01:19:46 +0000
Message-ID: <162952.patch.7b1a86501a6c@nixpkgs.nixlore.dev>
In-Reply-To: <162952@nixpkgs.nixlore.dev>
References: <162952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162952/commits/7b1a86501a6cb0dcd92a352bf9914411119a7995
X-GitHub-Login: AlexChalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add libgpod to the build for working ipod sync.
---
 pkgs/applications/audio/strawberry/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
index b607e2c9a0f1..4e9b2538130c 100644
--- a/pkgs/applications/audio/strawberry/default.nix
+++ b/pkgs/applications/audio/strawberry/default.nix
@@ -19,6 +19,7 @@
 , protobuf
 , sqlite
 , taglib
+, libgpod
 , libpulseaudio
 , libselinux
 , libsepol
@@ -63,6 +64,7 @@ mkDerivation rec {
     qtbase
     qtx11extras
   ] ++ lib.optionals stdenv.isLinux [
+    libgpod
     libpulseaudio
     libselinux
     libsepol
