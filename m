From: "jo!" <me@j0.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wip sulu alfa
Date: Sat, 08 Jul 2023 11:57:13 +0000
Message-ID: <242259.patch.e0bb083cf053@nixpkgs.nixlore.dev>
In-Reply-To: <242259@nixpkgs.nixlore.dev>
References: <242259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242259/commits/e0bb083cf053c34cf3ef323cb189f4eedc25d466
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/shipwright/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
index 182e2cf654ae..7f5702ad82bc 100644
--- a/pkgs/games/shipwright/default.nix
+++ b/pkgs/games/shipwright/default.nix
@@ -38,6 +38,7 @@
         The supported variants are:
          - debug: Ocarina of Time Debug PAL GC (not Master Quest)
          - pal-gc: Ocarina of Time PAL GameCube (may lead to crashes and instability)
+         - pal-n64-11: Ocarina of Time PAL GameCube
 
         This is optional if you have imported an Ocarina of Time Master Quest ROM.
         If so, please set oot.enable to false and ootMq.enable to true.
@@ -48,6 +49,7 @@
       sha1 = {
         debug = "cee6bc3c2a634b41728f2af8da54d9bf8cc14099";
         pal-gc = "0227d7c0074f2d0ac935631990da8ec5914597b4";
+        pal-n64-11 = "cfbb98d392e4a9d39da8285d10cbef3974c2f012";
       }.${variant} or (throw "Unsupported romVariant ${variant}. Valid options are 'debug' and 'pal-gc'.");
     };
   }
