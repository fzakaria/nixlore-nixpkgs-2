From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hip: 5.4.3 -> 5.4.4
Date: Sun, 26 Mar 2023 22:47:52 +0000
Message-ID: <223312.patch.82427c93fe40@nixpkgs.nixlore.dev>
In-Reply-To: <223312@nixpkgs.nixlore.dev>
References: <223312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223312/commits/82427c93fe40596a482a279d32529a5e2a8711c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/hip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/hip/default.nix b/pkgs/development/compilers/hip/default.nix
index 5aa423bbf84b..26fce1d8d490 100644
--- a/pkgs/development/compilers/hip/default.nix
+++ b/pkgs/development/compilers/hip/default.nix
@@ -49,7 +49,7 @@ let
   ];
 in stdenv.mkDerivation (finalAttrs: {
   pname = "hip-${hipPlatform}";
-  version = "5.4.3";
+  version = "5.4.4";
 
   outputs = [
     "out"
