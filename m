From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiowinreg: prompt_toolkit -> prompt-toolkit
Date: Tue, 27 Jul 2021 18:46:02 +0000
Message-ID: <131722.patch.092a33e05195@nixpkgs.nixlore.dev>
In-Reply-To: <131722@nixpkgs.nixlore.dev>
References: <131722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131722/commits/092a33e05195c1d68b28be1c1999f7f1c7146825
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiowinreg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiowinreg/default.nix b/pkgs/development/python-modules/aiowinreg/default.nix
index 3f9faad56e07..3bfbbf7c12bc 100644
--- a/pkgs/development/python-modules/aiowinreg/default.nix
+++ b/pkgs/development/python-modules/aiowinreg/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , pythonOlder
 , winacl
-, prompt_toolkit
+, prompt-toolkit
 }:
 
 buildPythonPackage rec {
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    prompt_toolkit
+    prompt-toolkit
     winacl
   ];
 
