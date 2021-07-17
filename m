From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.editables: cleanup
Date: Sat, 17 Jul 2021 19:19:42 +0000
Message-ID: <130476.patch.0bf3b62b2e36@nixpkgs.nixlore.dev>
In-Reply-To: <130476@nixpkgs.nixlore.dev>
References: <130476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130476/commits/0bf3b62b2e3643ec50648fb573e8dd753b37cde5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/editables/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/editables/default.nix b/pkgs/development/python-modules/editables/default.nix
index 9a3bac5abda5..917031653873 100644
--- a/pkgs/development/python-modules/editables/default.nix
+++ b/pkgs/development/python-modules/editables/default.nix
@@ -20,9 +20,12 @@ buildPythonPackage rec {
   # Tests not included in archive.
   doCheck = false;
 
+  pythonImportsCheck = [ "editables" ];
+
   meta = {
     description = "Editable installations";
-    homepage = https://github.com/pfmoore/editables;
+    maintainers = with maintainers; [ ];
+    homepage = "https://github.com/pfmoore/editables";
     license = lib.licenses.mit;
   };
 }
