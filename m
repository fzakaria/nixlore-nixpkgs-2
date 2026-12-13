From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beets-filetote: 1.3.7 -> 1.4.0
Date: Sun, 13 Dec 2026 15:07:09 +0000
Message-ID: <601887.patch.c81aabef24e9@nixpkgs.nixlore.dev>
In-Reply-To: <601887@nixpkgs.nixlore.dev>
References: <601887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601887/commits/c81aabef24e992c428822bdf9a6b57fa49ade2a4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c77600bf5229906a723c747646ce83a167559f4f)
---
 pkgs/development/python-modules/beets-filetote/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
index 944193a9cea4..37988435ed8d 100644
--- a/pkgs/development/python-modules/beets-filetote/default.nix
+++ b/pkgs/development/python-modules/beets-filetote/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "beets-filetote";
-  version = "1.3.7";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gtronset";
     repo = "beets-filetote";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W5ZZ30LzZLXSMxBBIEQB03Fh04ovETfacZE5gA4oqVM=";
+    hash = "sha256-QUihIkVqDfNI8CSF+/+/mqEHCg9hbiVZhOodA/5WrWg=";
   };
 
   build-system = [
@@ -56,7 +56,5 @@ buildPythonPackage (finalAttrs: {
     ];
     license = lib.licenses.mit;
     inherit (beets-minimal.meta) platforms;
-    # https://github.com/gtronset/beets-filetote/issues/402
-    broken = lib.versionAtLeast beets-minimal.version "2.14.0";
   };
 })
