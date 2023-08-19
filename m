From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] etlegacy: remove unused `runCommand` argument
Date: Sat, 19 Aug 2023 20:36:56 +0000
Message-ID: <250249.patch.51824a08f328@nixpkgs.nixlore.dev>
In-Reply-To: <250249@nixpkgs.nixlore.dev>
References: <250249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250249/commits/51824a08f3289f771594db0cf6b700392b2c0cf4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/etlegacy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
index deb10bf3842e..7c9863fcef97 100644
--- a/pkgs/games/etlegacy/default.nix
+++ b/pkgs/games/etlegacy/default.nix
@@ -5,7 +5,6 @@
   writeScriptBin,
   fetchFromGitHub,
   fetchurl,
-  runCommand,
   cmake,
   git,
   glew,
