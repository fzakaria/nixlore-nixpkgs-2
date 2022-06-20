From: "Luiz Aoqui" <lgfa29@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nomad: remove unnecessary linuxPackages inherit
Date: Mon, 20 Jun 2022 01:17:40 +0000
Message-ID: <178287.patch.8b774f93f007@nixpkgs.nixlore.dev>
In-Reply-To: <178287@nixpkgs.nixlore.dev>
References: <178287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178287/commits/8b774f93f0070737f5086f9218be2520e9e81ff8
X-GitHub-Login: lgfa29
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26933d43642f..bfbe48d4fda9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8727,11 +8727,9 @@ with pkgs;
   # https://github.com/hashicorp/nomad/blob/master/contributing/golang.md
   nomad_1_2 = callPackage ../applications/networking/cluster/nomad/1.2.nix {
     buildGoModule = buildGo117Module;
-    inherit (linuxPackages);
   };
   nomad_1_3 = callPackage ../applications/networking/cluster/nomad/1.3.nix {
     buildGoModule = buildGo117Module;
-    inherit (linuxPackages);
   };
 
   nomad-autoscaler = callPackage ../applications/networking/cluster/nomad-autoscaler { };
