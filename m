From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sgtpuzzles: 20220913 -> 20230403
Date: Sun, 19 Mar 2023 20:52:56 +0000
Message-ID: <222081.patch.923d7fa14911@nixpkgs.nixlore.dev>
In-Reply-To: <222081@nixpkgs.nixlore.dev>
References: <222081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222081/commits/923d7fa14911f7adfbb3e9b763c33330ec2367d2
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/sgt-puzzles/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/sgt-puzzles/default.nix b/pkgs/games/sgt-puzzles/default.nix
index 8b1e1d617c1c..5e8df0e335fa 100644
--- a/pkgs/games/sgt-puzzles/default.nix
+++ b/pkgs/games/sgt-puzzles/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "sgt-puzzles";
-  version = "20220913";
+  version = "20230403";
 
   src = fetchGit {
     url = "https://git.tartarus.org/simon/puzzles.git";
-    rev = "27dd36e3e642d255702789423bb001b3ff08e8e3";
+    rev = "8d3a93ce47237114a88d8bed81ab175994eb9a6b";
   };
 
   sgt-puzzles-menu = fetchurl {
