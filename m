From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] python3Packages.tensorflow: don't reference clang via python.pkgs.clang_5
Date: Wed, 08 Sep 2021 05:35:28 +0000
Message-ID: <137069.patch.33c833b5902b@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/33c833b5902bd118628ac661e512fd8185c24f44
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index b32846f30a55..76df2c815e09 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -5,6 +5,7 @@
 # Python libraries
 , absl-py
 , astunparse
+, clang_5
 , dill
 , flatbuffers-python
 , google-pasta
@@ -389,7 +390,7 @@ in buildPythonPackage {
     numpy
     opt-einsum
     protobuf
-    python.pkgs.clang_5
+    clang_5
     six
     tblib
     tensorflow-estimator_2
