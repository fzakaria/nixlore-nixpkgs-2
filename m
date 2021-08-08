From: "Harrison Houghton" <hora.rhino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] paraview: license is bsd3
Date: Sun, 08 Aug 2021 19:59:57 +0000
Message-ID: <133183.patch.1e0f240b10b9@nixpkgs.nixlore.dev>
In-Reply-To: <133183@nixpkgs.nixlore.dev>
References: <133183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133183/commits/1e0f240b10b98b6587d668bf9fa8b6399ca27de5
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/Kitware/ParaView/blob/master/Copyright.txt
---
 pkgs/applications/graphics/paraview/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/paraview/default.nix b/pkgs/applications/graphics/paraview/default.nix
index 73cd39568f2b..64072b83654e 100644
--- a/pkgs/applications/graphics/paraview/default.nix
+++ b/pkgs/applications/graphics/paraview/default.nix
@@ -108,7 +108,7 @@ in mkDerivation rec {
   meta = with lib; {
     homepage = "https://www.paraview.org/";
     description = "3D Data analysis and visualization application";
-    license = licenses.free;
+    license = licenses.bsd3;
     maintainers = with maintainers; [ guibert ];
     platforms = platforms.linux;
   };
