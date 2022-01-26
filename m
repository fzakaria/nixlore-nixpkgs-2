From: =?utf-8?q?Jo=C3=A3o_Capucho?= <jcapucho7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quartus-prime: add missing libudev0 dependency
Date: Wed, 26 Jan 2022 11:51:03 +0000
Message-ID: <156843.patch.87d9bb954459@nixpkgs.nixlore.dev>
In-Reply-To: <156843@nixpkgs.nixlore.dev>
References: <156843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156843/commits/87d9bb9544595c7814a350f50b5b87caba449898
X-GitHub-Login: JCapucho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/quartus-prime/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
index 773b1f278e0f..50366863d673 100644
--- a/pkgs/applications/editors/quartus-prime/default.nix
+++ b/pkgs/applications/editors/quartus-prime/default.nix
@@ -25,6 +25,7 @@ in buildFHSUserEnv rec {
     # qsys requirements
     xorg.libXtst
     xorg.libXi
+    libudev0-shim
   ];
   multiPkgs = pkgs: with pkgs; let
     # This seems ugly - can we override `libpng = libpng12` for all `pkgs`?
