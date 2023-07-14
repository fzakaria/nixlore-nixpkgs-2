From: "dmo" <dmo@dmo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] changed maintainers section
Date: Fri, 14 Jul 2023 07:49:58 +0000
Message-ID: <243425.patch.b427c832e603@nixpkgs.nixlore.dev>
In-Reply-To: <243425@nixpkgs.nixlore.dev>
References: <243425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243425/commits/b427c832e603bf7113d70a1dd70b8a46eae28d98
X-GitHub-Login: borg1622
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/arandr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/X11/arandr/default.nix b/pkgs/tools/X11/arandr/default.nix
index 15ddfb8d6d2e..07f6acc8f2c8 100644
--- a/pkgs/tools/X11/arandr/default.nix
+++ b/pkgs/tools/X11/arandr/default.nix
@@ -34,10 +34,10 @@ buildPythonApplication rec {
   nativeBuildInputs = [ gobject-introspection wrapGAppsHook ];
   propagatedBuildInputs = [ xrandr pygobject3 ];
 
-  meta = {
+  meta = with lib; {
     homepage = "https://christian.amsuess.com/tools/arandr/";
     description = "A simple visual front end for XRandR";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.domenkozar ];
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ domenkozar ];
   };
 }
