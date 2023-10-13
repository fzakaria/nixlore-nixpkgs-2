From: "Rakesh Gupta" <rakesh.gupta@formbay.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mtcnn: init at 0.1.1
Date: Fri, 13 Oct 2023 12:27:45 +0000
Message-ID: <260878.patch.17449ad78808@nixpkgs.nixlore.dev>
In-Reply-To: <260878@nixpkgs.nixlore.dev>
References: <260878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260878/commits/17449ad788082ab07cca7a474dde48a30728caa8
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mtcnn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mtcnn/default.nix b/pkgs/development/python-modules/mtcnn/default.nix
index 8133de94af09..36245bad1241 100644
--- a/pkgs/development/python-modules/mtcnn/default.nix
+++ b/pkgs/development/python-modules/mtcnn/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , opencv3
 , tensorflow
-, Keras
+, keras
 }:
 
 
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     opencv3
-    Keras
+    keras
     tensorflow
   ];
 
