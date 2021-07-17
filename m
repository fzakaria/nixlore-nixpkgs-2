From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sat, 17 Jul 2021 19:19:43 +0000
Message-ID: <130476.patch.e1f4c57ac0ae@nixpkgs.nixlore.dev>
In-Reply-To: <130476@nixpkgs.nixlore.dev>
References: <130476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130476/commits/e1f4c57ac0ae7648280d71bd2b62b6e1e7e93976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/editables/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/editables/default.nix b/pkgs/development/python-modules/editables/default.nix
index 917031653873..ee902d772c99 100644
--- a/pkgs/development/python-modules/editables/default.nix
+++ b/pkgs/development/python-modules/editables/default.nix
@@ -22,10 +22,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "editables" ];
 
-  meta = {
+  meta = with lib; {
     description = "Editable installations";
     maintainers = with maintainers; [ ];
     homepage = "https://github.com/pfmoore/editables";
-    license = lib.licenses.mit;
+    license = licenses.mit;
   };
 }
