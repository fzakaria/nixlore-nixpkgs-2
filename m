From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steam/fhsenv.nix: Add libindicator-gtk2 and libdbusmenu-gtk2
Date: Sun, 10 Jul 2022 23:42:59 +0000
Message-ID: <181023.patch.07f87860f530@nixpkgs.nixlore.dev>
In-Reply-To: <181023@nixpkgs.nixlore.dev>
References: <181023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181023/commits/07f87860f530406a3a1bb581ca9c8712b9d89cc1
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes steam tray icon showing up but not being interactable
---
 pkgs/games/steam/fhsenv.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 86c04b5757a2..96b67e2f2645 100644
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
