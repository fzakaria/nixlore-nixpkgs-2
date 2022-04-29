From: "Tobias Pankrath" <tobias@pankrath.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dmd: 2.97.2 -> 2.99.1
Date: Fri, 29 Apr 2022 12:35:40 +0000
Message-ID: <170903.patch.81a9117de0a9@nixpkgs.nixlore.dev>
In-Reply-To: <170903@nixpkgs.nixlore.dev>
References: <170903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170903/commits/81a9117de0a9944ab6a550124c799ab0dfbdcc42
X-GitHub-Login: Panke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dmd/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index 446c1df57b16..0635022f9e95 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -3,10 +3,10 @@
 , curl, tzdata, gdb, Foundation, git, callPackage
 , targetPackages, fetchpatch, bash
 , HOST_DMD? "${callPackage ./bootstrap.nix { }}/bin/dmd"
-, version? "2.097.2"
-, dmdSha256? "16ldkk32y7ln82n7g2ym5d1xf3vly3i31hf8600cpvimf6yhr6kb"
-, druntimeSha256? "1sayg6ia85jln8g28vb4m124c27lgbkd6xzg9gblss8ardb8dsp1"
-, phobosSha256? "0czg13h65b6qwhk9ibya21z3iv3fpk3rsjr3zbcrpc2spqjknfw5"
+, version? "2.099.1"
+, dmdSha256? "0OJaWzq768fpH0lMiQmcKvZJk/vxKi2xub9TmFzx9NQ="
+, druntimeSha256? "JtHWKrn7BwISX7XmnNt9knpVId4aWL8OkhdNWc9R1LU="
+, phobosSha256? "TKMv9mobJCyjD75gTmW5iPeWVQ9SfHJsGiJ/SBKGcS8="
 }:
 
 let
