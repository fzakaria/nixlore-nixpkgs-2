From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <muscaln@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polymc: 1.3.0 -> 1.3.1
Date: Sun, 29 May 2022 17:56:28 +0000
Message-ID: <175334.patch.ce5a9e1b7560@nixpkgs.nixlore.dev>
In-Reply-To: <175334@nixpkgs.nixlore.dev>
References: <175334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175334/commits/ce5a9e1b7560484593922cf5ff0001e53f48dd48
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/polymc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/polymc/default.nix b/pkgs/games/polymc/default.nix
index 2ec92d43851e..a0f4abc1e7ce 100644
--- a/pkgs/games/polymc/default.nix
+++ b/pkgs/games/polymc/default.nix
@@ -19,13 +19,13 @@
 
 mkDerivation rec {
   pname = "polymc";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "PolyMC";
     repo = "PolyMC";
     rev = version;
-    sha256 = "sha256-zXO436MjzcCivM/NqC+QzSxzyL4RqsaujwrIySpgJy0=";
+    sha256 = "sha256-oTzhKGDi1Kr3JXY9dYQf1rVDPFr52tJ7L+rb5LCbtBE=";
     fetchSubmodules = true;
   };
 
