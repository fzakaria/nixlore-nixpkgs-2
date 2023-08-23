From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix homepage
Date: Wed, 23 Aug 2023 10:53:26 +0000
Message-ID: <250956.patch.2610659868f2@nixpkgs.nixlore.dev>
In-Reply-To: <250956@nixpkgs.nixlore.dev>
References: <250956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250956/commits/2610659868f22443997badf74c4881a9ca822e61
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/freecad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
index 1fcda320f7e3b..584ad0e79f4f3 100644
--- a/pkgs/applications/graphics/freecad/default.nix
+++ b/pkgs/applications/graphics/freecad/default.nix
@@ -148,7 +148,7 @@ mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "https://www.freecadweb.org/";
+    homepage = "https://www.freecad.org";
     description = "General purpose Open Source 3D CAD/MCAD/CAx/CAE/PLM modeler";
     longDescription = ''
       FreeCAD is an open-source parametric 3D modeler made primarily to design
