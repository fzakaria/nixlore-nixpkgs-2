From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appimageTools: remove python2 from FHS env
Date: Sun, 27 Nov 2022 17:57:14 +0000
Message-ID: <203305.patch.f920b8be1c97@nixpkgs.nixlore.dev>
In-Reply-To: <203305@nixpkgs.nixlore.dev>
References: <203305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203305/commits/f920b8be1c974afadefd8257fe911bfc467820c3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been EOL since January 1, 2020.

(cherry picked from commit f76fb4ed6878836d1b414285a1dcd1d5b9e19ef5)
---
 pkgs/build-support/appimage/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 6d4dbfbe421b..0adf724d77d4 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -71,7 +71,6 @@ rec {
       gtk3
       bashInteractive
       gnome.zenity
-      python2
       xorg.xrandr
       which
       perl
