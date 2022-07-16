From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steam/fhsenv.nix: Add libindicator-gtk2 and libdbusmenu-gtk2
Date: Sat, 16 Jul 2022 21:34:37 +0000
Message-ID: <181766.patch.19292eb11fab@nixpkgs.nixlore.dev>
In-Reply-To: <181766@nixpkgs.nixlore.dev>
References: <181766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181766/commits/19292eb11fab3ffe165e4f948289031196502323
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes steam tray icon showing up but not being interactable

(cherry picked from commit 07f87860f530406a3a1bb581ca9c8712b9d89cc1)
---
 pkgs/games/steam/fhsenv.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index d18accd0d546..3587b780dfb8 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -195,6 +195,8 @@ in buildFHSUserEnv rec {
     SDL2_ttf
     SDL2_mixer
     libappindicator-gtk2
+    libindicator-gtk2
+    libdbusmenu-gtk2
     libcaca
     libcanberra
     libgcrypt
