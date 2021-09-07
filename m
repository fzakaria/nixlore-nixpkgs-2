From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astromenace: add meta.mainProgram
Date: Tue, 07 Sep 2021 09:14:28 +0000
Message-ID: <136975.patch.ef17119db669@nixpkgs.nixlore.dev>
In-Reply-To: <136975@nixpkgs.nixlore.dev>
References: <136975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136975/commits/ef17119db669c032822de67b75cfa07773a1d2d6
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

else it does not start
---
 pkgs/games/astromenace/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/astromenace/default.nix b/pkgs/games/astromenace/default.nix
index cbe2385ea125..16b087d1e4d0 100644
--- a/pkgs/games/astromenace/default.nix
+++ b/pkgs/games/astromenace/default.nix
@@ -33,5 +33,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.viewizard.com/";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
+    mainProgram = "AstroMenace";
   };
 }
