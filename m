From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foxdot: add foxdot application alias
Date: Wed, 06 Oct 2021 16:30:02 +0000
Message-ID: <140772.patch.aac55f4ea27c@nixpkgs.nixlore.dev>
In-Reply-To: <140772@nixpkgs.nixlore.dev>
References: <140772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140772/commits/aac55f4ea27c0e21081c351e22525d5b5c523f83
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f5f4114b467..10b01019adba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1623,6 +1623,8 @@ with pkgs;
 
   font-config-info = callPackage ../tools/misc/font-config-info { };
 
+  foxdot = with python3Packages; toPythonApplication foxdot;
+
   fxlinuxprintutil = callPackage ../tools/misc/fxlinuxprintutil { };
 
   genann = callPackage ../development/libraries/genann { };
