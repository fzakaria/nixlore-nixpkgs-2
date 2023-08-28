From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] olive-editor: 2023-03-20 -> 2023-06-12
Date: Mon, 28 Aug 2023 00:56:15 +0000
Message-ID: <251871.patch.ff95916d5571@nixpkgs.nixlore.dev>
In-Reply-To: <251871@nixpkgs.nixlore.dev>
References: <251871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251871/commits/ff95916d557168863f4b2bd67ca44ca1ddb72470
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/olive-editor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
index fed5ec99ab009..419876236f783 100644
--- a/pkgs/applications/video/olive-editor/default.nix
+++ b/pkgs/applications/video/olive-editor/default.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation {
   pname = "olive-editor";
-  version = "unstable-2023-03-20";
+  version = "unstable-2023-06-12";
 
   src = fetchFromGitHub {
     fetchSubmodules = true;
     owner = "olive-editor";
     repo = "olive";
-    rev = "8ca16723613517c41304de318169d27c571b90af";
-    sha256 = "sha256-lL90+8L7J7pjvhbqfeIVF0WKgl6qQzNun8pL9YPL5Is=";
+    rev = "2036fffffd0e24b7458e724b9084ae99c9507c64";
+    sha256 = "sha256-qee9/WTvTy5jWLowvZJOwAjrqznRhJR+u9dYsnCN/Qs=";
   };
 
   cmakeFlags = [
