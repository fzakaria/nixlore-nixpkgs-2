From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages: update nodejs to 16
Date: Fri, 05 May 2023 20:33:36 +0000
Message-ID: <230184.patch.d23d16c1dae1@nixpkgs.nixlore.dev>
In-Reply-To: <230184@nixpkgs.nixlore.dev>
References: <230184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230184/commits/d23d16c1dae1eae13e150a34877c177b3877d830
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 69f88d3aaf4e..4d049d0b34c1 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -3,7 +3,7 @@
 let
 
   # To control nodejs version we pass down
-  nodejs = pkgs.nodejs_14;
+  nodejs = pkgs.nodejs_16;
 
   fetchElmDeps = pkgs.callPackage ./fetchElmDeps.nix { };
 
