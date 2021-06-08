From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam/fhsenv: add pipewire as hard requirement
Date: Tue, 08 Jun 2021 15:54:43 +0000
Message-ID: <126223.patch.0b3e6d97e13c@nixpkgs.nixlore.dev>
In-Reply-To: <126223@nixpkgs.nixlore.dev>
References: <126223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126223/commits/0b3e6d97e13cf10a55273ceeb874fb6f7f8b30ff
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1817df0beb89a26050c5e1a7f9a12e4256cab427)
---
 pkgs/games/steam/fhsenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 857cd3b3f480..09ce407369a2 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -91,6 +91,7 @@ in buildFHSUserEnv rec {
     xorg.libXfixes
     libGL
     libva
+    pipewire.lib
 
     # Not formally in runtime but needed by some games
     at-spi2-atk
