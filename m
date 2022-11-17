From: "D Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.versioningit: 2.0.1 -> 2.1.0
Date: Thu, 17 Nov 2022 15:08:56 +0000
Message-ID: <201642.patch.1404f230f103@nixpkgs.nixlore.dev>
In-Reply-To: <201642@nixpkgs.nixlore.dev>
References: <201642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201642/commits/1404f230f103e97d68afaf5ab6b08dd2ee48200e
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jwodder/versioningit/blob/master/CHANGELOG.md#v210-2022-10-25
---
 pkgs/development/python-modules/versioningit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/versioningit/default.nix b/pkgs/development/python-modules/versioningit/default.nix
index 5f058d5f1b15..f78f2fbf4e55 100644
--- a/pkgs/development/python-modules/versioningit/default.nix
+++ b/pkgs/development/python-modules/versioningit/default.nix
@@ -16,13 +16,13 @@
 
 buildPythonPackage rec {
   pname = "versioningit";
-  version = "2.0.1";
+  version = "2.1.0";
   disabled = pythonOlder "3.8";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-gJfiYNm99nZYW9gTO/e1//rDeox2KWJVtC2Gy1EqsuM=";
+    hash = "sha256-c/KWXjDS6/1/+ra/JjaPIjdXBiLdKknH+8GZXenGdtY=";
   };
 
   postPatch = ''
