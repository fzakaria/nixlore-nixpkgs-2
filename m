From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/build-support/mkshell/default.nix
Date: Sun, 02 Jan 2022 11:06:43 +0000
Message-ID: <153194.patch.60e0f3b62127@nixpkgs.nixlore.dev>
In-Reply-To: <153194@nixpkgs.nixlore.dev>
References: <153194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153194/commits/60e0f3b62127a218254a49702b052e1b9daa51e4
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Cole Helbling <cole.e.helbling@outlook.com>
---
 pkgs/build-support/mkshell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
index c9de7f24b24c..e7552f434848 100644
--- a/pkgs/build-support/mkshell/default.nix
+++ b/pkgs/build-support/mkshell/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation ({
 
   buildPhase = ''
     echo "------------------------------------------------------------" >>$out
-    echo " WARNING: this file existence or location is not guaranteed." >>$out
+    echo " WARNING: the existence of this path is not guaranteed." >>$out
     echo " It is an internal implementation detail for pkgs.mkShell."   >>$out
     echo "------------------------------------------------------------" >>$out
     echo >> $out
