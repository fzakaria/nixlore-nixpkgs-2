From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixopsUnstable: fix build
Date: Thu, 10 Nov 2022 08:58:53 +0000
Message-ID: <200496.patch.0406cab290a6@nixpkgs.nixlore.dev>
In-Reply-To: <200496@nixpkgs.nixlore.dev>
References: <200496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200496/commits/0406cab290a64a81f55b3eba8086c975aa3f5124
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../poetry2nix/poetry2nix/overrides/build-systems.json   | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
index 1848556c8c19..79625f52e7b8 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
@@ -2052,6 +2052,9 @@
   "boschshcpy": [
     "setuptools"
   ],
+  "boto": [
+    "setuptools"
+  ],
   "boto3": [
     "setuptools"
   ],
@@ -7648,6 +7651,9 @@
   "libvirt": [
     "setuptools"
   ],
+  "libvirt-python": [
+    "setuptools"
+  ],
   "license-expression": [
     "setuptools",
     "setuptools-scm"
@@ -16721,7 +16727,8 @@
     "setuptools"
   ],
   "typing-extensions": [
-    "flit-core"
+    "flit-core",
+    "setuptools"
   ],
   "typing-inspect": [
     "setuptools"
