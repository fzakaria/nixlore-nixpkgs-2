From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroic: don't use the `kdialog` top-level alias
Date: Wed, 12 Oct 2022 06:45:22 +0000
Message-ID: <195628.patch.b2a5c364d7ce@nixpkgs.nixlore.dev>
In-Reply-To: <195628@nixpkgs.nixlore.dev>
References: <195628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195628/commits/b2a5c364d7ce47254c5777ed4914281dbc1c7add
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/log/ygsis1s955063im3i37cqwb9grfjyfsz-nixpkgs-release-checks.drv
---
 pkgs/games/heroic/fhsenv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
index 72b67f06050f..75012f405f81 100644
--- a/pkgs/games/heroic/fhsenv.nix
+++ b/pkgs/games/heroic/fhsenv.nix
@@ -15,7 +15,7 @@ buildFHSUserEnv {
     curl
     gawk
     gnome.zenity
-    kdialog
+    plasma5Packages.kdialog
     mangohud
     nettools
     opencl-headers
