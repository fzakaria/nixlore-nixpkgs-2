From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python311Packages.hahomematic: enable tests
Date: Tue, 08 Aug 2023 07:53:19 +0000
Message-ID: <247885.patch.90f091fe7039@nixpkgs.nixlore.dev>
In-Reply-To: <247885@nixpkgs.nixlore.dev>
References: <247885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247885/commits/90f091fe703903b17ce15fe05e885342fe03a967
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hahomematic/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
index 7fc8711be924..627455815992 100644
--- a/pkgs/development/python-modules/hahomematic/default.nix
+++ b/pkgs/development/python-modules/hahomematic/default.nix
@@ -47,9 +47,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # Starting with 0.30 the tests are broken, check with the next major release
-  doCheck = false;
-
   pythonImportsCheck = [
     "hahomematic"
   ];
