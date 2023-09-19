From: "nyanotech" <nyanotechnology@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-lint: 6.19.0 -> 6.20.0
Date: Tue, 19 Sep 2023 21:53:01 +0000
Message-ID: <256191.patch.2a7bd72b8c1e@nixpkgs.nixlore.dev>
In-Reply-To: <256191@nixpkgs.nixlore.dev>
References: <256191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256191/commits/2a7bd72b8c1e52cde1f49feb2e8178dedd3de9bf
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/lint.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/ansible/lint.nix b/pkgs/tools/admin/ansible/lint.nix
index 617c600c55ce..bbdde0e60f72 100644
--- a/pkgs/tools/admin/ansible/lint.nix
+++ b/pkgs/tools/admin/ansible/lint.nix
@@ -6,12 +6,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "ansible-lint";
-  version = "6.19.0";
+  version = "6.20.0";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-JsOqEkljatkIRJ7yBL4KBDpa8R6jvUWUnI5KaA8hfn4=";
+    hash = "sha256-7BO/LrZUd/Rkq468YiNVKr/mjLP2WD3JEdhGAP0ZGts=";
   };
 
   postPatch = ''
