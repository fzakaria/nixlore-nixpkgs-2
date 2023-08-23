From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.fonttools: 4.42.1 -> 4.43.1
Date: Wed, 23 Aug 2023 22:59:24 +0000
Message-ID: <251054.patch.b7c56c86edcd@nixpkgs.nixlore.dev>
In-Reply-To: <251054@nixpkgs.nixlore.dev>
References: <251054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251054/commits/b7c56c86edcd9e8a40112c9e2c7c6c7d943948c2
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/development/python-modules/fonttools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fonttools/default.nix b/pkgs/development/python-modules/fonttools/default.nix
index 3129203f07151..428ac206d8459 100644
--- a/pkgs/development/python-modules/fonttools/default.nix
+++ b/pkgs/development/python-modules/fonttools/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage rec {
   pname = "fonttools";
-  version = "4.42.1";
+  version = "4.43.1";
 
   disabled = pythonOlder "3.7";
 
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner  = pname;
     repo   = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-fcFFJi9Hr0m74LwFIhhhm/bMfxepAvg4/ymU53MmsPg=";
+    hash = "sha256-jWn0gF91Baq7bZT4HDr+NTqGoTosYRMF6bsaReqWBRo=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
