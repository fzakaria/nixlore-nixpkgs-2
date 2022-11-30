From: "tpob" <tpob@tpob.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] rchitect: 0.3.32 -> 0.3.39
Date: Wed, 30 Nov 2022 08:36:23 +0000
Message-ID: <203725.patch.b0163d746800@nixpkgs.nixlore.dev>
In-Reply-To: <203725@nixpkgs.nixlore.dev>
References: <203725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203725/commits/b0163d746800e9a3538a6229a45fa0a5fc4ce535
X-GitHub-Login: TTTPOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rchitect/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
index aa86d5d20aa5..f06983c5e9b3 100644
--- a/pkgs/development/python-modules/rchitect/default.nix
+++ b/pkgs/development/python-modules/rchitect/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "rchitect";
-  version = "0.3.32";
+  version = "0.3.39";
 
   src = fetchFromGitHub {
     owner = "randy3k";
     repo = pname;
-    rev = "0f3d5a191cca895a1cb9c41f8391520a08e8b9fc";
-    sha256 = "B+laYoW1XEq+XOoD/gjDngy8o9OSFJPpqdXVpvDIjLA=";
+    rev = "v${version}";
+    sha256 = "Hl2sYV8YVTzVHJr9LJDzuswoLgjVLT0kFIpIdt+uRzE=";
   };
 
   postPatch = ''
