From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.tokenize-rt: 4.2.1 -> 5.0.0
Date: Tue, 04 Oct 2022 20:03:27 +0000
Message-ID: <194478.patch.9b04f3b117ad@nixpkgs.nixlore.dev>
In-Reply-To: <194478@nixpkgs.nixlore.dev>
References: <194478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194478/commits/9b04f3b117ad5e289dac23164edea262feaf3289
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tokenize-rt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tokenize-rt/default.nix b/pkgs/development/python-modules/tokenize-rt/default.nix
index 556c35c30705..33cec351013f 100644
--- a/pkgs/development/python-modules/tokenize-rt/default.nix
+++ b/pkgs/development/python-modules/tokenize-rt/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "tokenize-rt";
-  version = "4.2.1";
+  version = "5.0.0";
   disabled = isPy27;
 
   src = fetchFromGitHub {
     owner = "asottile";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-YNt4YwkuA3DVq4EjJaIES9V3A6ENa3k6/qVKisjA5Pc=";
+    sha256 = "sha256-AIHTnj0Mx6BcM14Rbp7h0n6drvjXiQi39EcyFrYzTOI=";
   };
 
   checkInputs = [ pytestCheckHook ];
