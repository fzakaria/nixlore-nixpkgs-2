From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hip: 5.4.2 -> 5.4.3
Date: Tue, 07 Feb 2023 22:34:12 +0000
Message-ID: <215195.patch.c3f96ef36267@nixpkgs.nixlore.dev>
In-Reply-To: <215195@nixpkgs.nixlore.dev>
References: <215195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215195/commits/c3f96ef36267386263f4fc72a4b39a92e6db9eca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/hip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/hip/default.nix b/pkgs/development/compilers/hip/default.nix
index 610fffa03879..5aa423bbf84b 100644
--- a/pkgs/development/compilers/hip/default.nix
+++ b/pkgs/development/compilers/hip/default.nix
@@ -49,7 +49,7 @@ let
   ];
 in stdenv.mkDerivation (finalAttrs: {
   pname = "hip-${hipPlatform}";
-  version = "5.4.2";
+  version = "5.4.3";
 
   outputs = [
     "out"
