From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/raysession/default.nix
Date: Fri, 09 Jun 2023 00:17:34 +0000
Message-ID: <236762.patch.454f6385eeba@nixpkgs.nixlore.dev>
In-Reply-To: <236762@nixpkgs.nixlore.dev>
References: <236762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236762/commits/454f6385eebaa2c6b99d1c0d3ba049d7a086e401
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/applications/audio/raysession/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/raysession/default.nix b/pkgs/applications/audio/raysession/default.nix
index 579a7ce93af1..f12fd7a15c00 100644
--- a/pkgs/applications/audio/raysession/default.nix
+++ b/pkgs/applications/audio/raysession/default.nix
@@ -36,7 +36,7 @@ buildPythonApplication rec {
   ];
 
   postFixup = ''
-    wrapPythonProgramsIn "$out/share/raysession/src" "$out $pythonPath" "$out/bin"
+    wrapPythonProgramsIn "$out/share/raysession/src" "$out $pythonPath"
     for file in $out/bin/*; do
       wrapQtApp "$file"
     done
