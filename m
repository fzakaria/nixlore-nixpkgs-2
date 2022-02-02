From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] steam: fix system tray
Date: Wed, 02 Feb 2022 22:26:22 +0000
Message-ID: <157907.patch.e058795b1200@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907/commits/e058795b1200dd09c909fc0aab5b99d94d7fab54
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/fhsenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index d18accd0d546..183240a381f1 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -85,6 +85,7 @@ in buildFHSUserEnv rec {
     harfbuzz
     libthai
     pango
+    libdbusmenu-gtk3 # system tray
 
     # Not formally in runtime but needed by some games
     at-spi2-atk
