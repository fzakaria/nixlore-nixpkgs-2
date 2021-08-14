From: "NetForceExplorer" <fischbach.tobias-michael@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Update pkgs/tools/graphics/grace/default.nix
Date: Sat, 14 Aug 2021 19:06:25 +0000
Message-ID: <134067.patch.2f6922580796@nixpkgs.nixlore.dev>
In-Reply-To: <134067@nixpkgs.nixlore.dev>
References: <134067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134067/commits/2f692258079656aba28a886a8060aee8c2344c67
X-GitHub-Login: NetForceExplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Artturi <Artturin@artturin.com>
---
 pkgs/tools/graphics/grace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/grace/default.nix b/pkgs/tools/graphics/grace/default.nix
index f959fb651fad..17efb2e3751d 100644
--- a/pkgs/tools/graphics/grace/default.nix
+++ b/pkgs/tools/graphics/grace/default.nix
@@ -58,7 +58,7 @@ gccStdenv.mkDerivation rec {
       homepage = "https://plasma-gate.weizmann.ac.il/Grace/";
       description = "Grace is a WYSIWYG 2D plotting tool for the X Window System and M*tif. Grace is a descendant of ACE/gr, also known as Xmgr, and runs on practically any version of Unix-like OS.";
     platforms = platforms.linux ++ platforms.darwin;
-    license = {
+    license = licenses.gpl2Only;
       # GNU GENERAL PUBLIC LICENSE
 
       # Version 2, June 1991
