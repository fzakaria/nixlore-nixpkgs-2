From: =?utf-8?q?Vojt=C4=9Bch_K=C3=A1n=C4=9B?= <vojtech.kane@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] natron: update license
Date: Thu, 29 Apr 2021 22:20:40 +0000
Message-ID: <121212.patch.68f2fe275b79@nixpkgs.nixlore.dev>
In-Reply-To: <121212@nixpkgs.nixlore.dev>
References: <121212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121212/commits/68f2fe275b79790d37140d631d5fd4ba2d65296a
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on upstream's commit 9ab1bb99430a2430e5b051d6313676188e23d584
---
 pkgs/applications/video/natron/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
index 02a7710c42a1..052d59cbb1d3 100644
--- a/pkgs/applications/video/natron/default.nix
+++ b/pkgs/applications/video/natron/default.nix
@@ -123,7 +123,7 @@ stdenv.mkDerivation {
       functionalities to Adobe After Effects and Nuke by The Foundry.
     '';
     homepage = "https://natron.fr/";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Plus;
     maintainers = with maintainers; [ puffnfresh vojta001 ];
     platforms = platforms.linux;
   };
