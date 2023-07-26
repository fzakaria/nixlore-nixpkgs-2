From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] linuxPackages.rtl8821au: unstable-2023-03-22 -> unstable-2023-07-20
Date: Wed, 26 Jul 2023 00:35:30 +0000
Message-ID: <245464.patch.3d30df780929@nixpkgs.nixlore.dev>
In-Reply-To: <245464@nixpkgs.nixlore.dev>
References: <245464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245464/commits/3d30df7809296c33bdc1d0433124b716c73f3445
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/morrownr/8821au-20210708/compare/a133274b0532c17318e8790b771566f4a6b12b7c...072413261b6966b0c666898e69d7d41fb281094f
(cherry picked from commit 067d3fb75ea70a8eeb103f54ccc87066f62d389b)
---
 pkgs/os-specific/linux/rtl8821au/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8821au/default.nix b/pkgs/os-specific/linux/rtl8821au/default.nix
index 37494d9c37ec..509c2470d8f8 100644
--- a/pkgs/os-specific/linux/rtl8821au/default.nix
+++ b/pkgs/os-specific/linux/rtl8821au/default.nix
@@ -1,14 +1,14 @@
 { lib, stdenv, fetchFromGitHub, kernel, bc, nukeReferences }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "rtl8821au";
-  version = "${kernel.version}-unstable-2023-03-22";
+  version = "${kernel.version}-unstable-2023-07-20";
 
   src = fetchFromGitHub {
     owner = "morrownr";
     repo = "8821au-20210708";
-    rev = "a133274b0532c17318e8790b771566f4a6b12b7c";
-    hash = "sha256-xn2cmbtqQhLM9qLCEvVhCuoCa7y8LM4sevPqv3a6pBw=";
+    rev = "072413261b6966b0c666898e69d7d41fb281094f";
+    hash = "sha256-yC9knXR+bZwQ4S22zG188b3p3iTzUAFbvSqOFdne7po=";
   };
 
   nativeBuildInputs = [ bc nukeReferences ] ++ kernel.moduleBuildDependencies;
