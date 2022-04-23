From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] groff: enableParallelBuilding
Date: Sat, 23 Apr 2022 16:14:53 +0000
Message-ID: <169965.patch.7e3e1ffd937a@nixpkgs.nixlore.dev>
In-Reply-To: <169965@nixpkgs.nixlore.dev>
References: <169965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169965/commits/7e3e1ffd937a14a270c071534b493cc5010deb88
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was disabled in 2015 in commit 0cc883f2ee12b8454bfff63d0d26c99bc8da2ca7

works fine now
---
 pkgs/tools/text/groff/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/groff/default.nix b/pkgs/tools/text/groff/default.nix
index cb57fb2bb07f..575b89ba318a 100644
--- a/pkgs/tools/text/groff/default.nix
+++ b/pkgs/tools/text/groff/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "man" "doc" "info" "perl" ];
 
-  enableParallelBuilding = false;
+  enableParallelBuilding = true;
 
   patches = [
     ./0001-Fix-cross-compilation-by-looking-for-ar.patch
