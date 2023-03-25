From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/27] Minor formatting improvements
Date: Sat, 25 Mar 2023 01:13:53 +0000
Message-ID: <222981.patch.c9b8398d3608@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/c9b8398d360838a055711b0bb9417df3a81e9a41
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/fileset.nix b/lib/fileset.nix
index 1ecb3dbfb0a2..8805d49183f3 100644
--- a/lib/fileset.nix
+++ b/lib/fileset.nix
@@ -528,9 +528,9 @@ in {
     };
 
   /*
-  Coerce a value to a fileset:
+  Coerce a value to a file set:
 
-  - If the value is a fileset already, return it directly
+  - If the value is a file set already, return it directly
 
   - If the value is a path pointing to a file, return a file set with that single file
 
@@ -625,7 +625,7 @@ in {
   */
   union = lhs: rhs:
     let
-      normalised = _normaliseBase "intersect" [
+      normalised = _normaliseBase "union" [
         {
           context = "first argument";
           value = lhs;
