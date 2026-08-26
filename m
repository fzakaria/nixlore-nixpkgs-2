From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duo-unix: 2.2.3 -> 2.5.0
Date: Wed, 26 Aug 2026 01:13:28 +0000
Message-ID: <556591.patch.b5ea0441f3b8@nixpkgs.nixlore.dev>
In-Reply-To: <556591@nixpkgs.nixlore.dev>
References: <556591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556591/commits/b5ea0441f3b8839ce9f8c3089c91d7f3a6ec52e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duo-unix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/duo-unix/package.nix b/pkgs/by-name/du/duo-unix/package.nix
index f63ac67da39b..9e6edafc0843 100644
--- a/pkgs/by-name/du/duo-unix/package.nix
+++ b/pkgs/by-name/du/duo-unix/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "duo-unix";
-  version = "2.2.3";
+  version = "2.5.0";
 
   src = fetchurl {
     url = "https://dl.duosecurity.com/duo_unix-${finalAttrs.version}.tar.gz";
-    hash = "sha256-t7MBY4P0Nz4m3FZv7LlOe4uX632bVGR9zKNyeQAYwD4=";
+    hash = "sha256-PVGPxgNALc6xkIwD2ESxEVH4g4XYvrCl9a3LmWgFPHQ=";
   };
 
   buildInputs = [
