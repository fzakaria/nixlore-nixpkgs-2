From: "JCoMcL" <rapcyss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add jcomcl as maintainer
Date: Mon, 16 May 2022 15:49:30 +0000
Message-ID: <173278.patch.fa9e1bdfe8c0@nixpkgs.nixlore.dev>
In-Reply-To: <173278@nixpkgs.nixlore.dev>
References: <173278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173278/commits/fa9e1bdfe8c0ab643fd966ccf0dc50aad76d262c
X-GitHub-Login: JCoMcL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                  | 4 ++++
 pkgs/development/python-modules/cgal/default.nix | 1 +
 2 files changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 574ce1a9897b..7b0243638a33 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5749,6 +5749,10 @@
     githubId = 938744;
     name = "John Chadwick";
   };
+  jcomcl = {
+    name = "J. CoMcL";
+    email = "jordan.conwaymcl@gmail.com";
+  };
   jcouyang = {
     email = "oyanglulu@gmail.com";
     github = "jcouyang";
diff --git a/pkgs/development/python-modules/cgal/default.nix b/pkgs/development/python-modules/cgal/default.nix
index 2b3a0a151547..7cf2decddd45 100644
--- a/pkgs/development/python-modules/cgal/default.nix
+++ b/pkgs/development/python-modules/cgal/default.nix
@@ -32,6 +32,7 @@ toPythonModule (stdenv.mkDerivation rec {
     description = "CGAL bindings using SWIG";
     homepage = "https://github.com/CGAL/cgal-swig-bindings";
     license = licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ jcomcl ];
   };
 })
 
