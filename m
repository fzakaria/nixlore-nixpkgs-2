From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steam: remove networkmanager098
Date: Sat, 05 Mar 2022 15:24:30 +0000
Message-ID: <162904.patch.f7b9b803ec3a@nixpkgs.nixlore.dev>
In-Reply-To: <162904@nixpkgs.nixlore.dev>
References: <162904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162904/commits/f7b9b803ec3a2ee4d7aee499bff72c5b6bf26d00
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It causes Steam to not find its local installation on my machine somehow and we
don't need it AFAICT
---
 pkgs/games/steam/fhsenv.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index e54e87bf48b8..3cb372a72f93 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -167,7 +167,6 @@ in buildFHSUserEnv rec {
     ffmpeg
     # Only libraries are needed from those two
     libudev0-shim
-    networkmanager098
 
     # Verified games requirements
     xorg.libXt
