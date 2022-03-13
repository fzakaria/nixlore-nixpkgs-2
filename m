From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pkgs/build-support/fetchurl/mirrors.nix: remove metalab
Date: Sun, 13 Mar 2022 21:42:50 +0000
Message-ID: <164046.patch.b988e9a1f9aa@nixpkgs.nixlore.dev>
In-Reply-To: <164046@nixpkgs.nixlore.dev>
References: <164046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164046/commits/b988e9a1f9aab982c5adc95143df37417b82a951
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/mirrors.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 8145ffa51792..954c88d1bafa 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -108,13 +108,6 @@
     "ftp://ftp.metalab.unc.edu/pub/linux/"
   ];
 
-  # Metalab (to be removed)
-  metalab = [
-    "ftp://ftp.gwdg.de/pub/linux/metalab/"
-    "ftp://ftp.metalab.unc.edu/pub/linux/"
-  ];
-
-
   # ImageMagick mirrors, see https://www.imagemagick.org/script/mirror.php
   imagemagick = [
     "https://www.imagemagick.org/download/"
