From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pytest-tap: fix copy-&-paste error
Date: Tue, 27 Dec 2022 14:58:20 +0000
Message-ID: <207977.patch.63a687ad75da@nixpkgs.nixlore.dev>
In-Reply-To: <207977@nixpkgs.nixlore.dev>
References: <207977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207977/commits/63a687ad75da4e75d7342d522137c3d11cbcb1ad
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-tap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-tap/default.nix b/pkgs/development/python-modules/pytest-tap/default.nix
index 8b935c4f91f0..dd545a5b6dd6 100644
--- a/pkgs/development/python-modules/pytest-tap/default.nix
+++ b/pkgs/development/python-modules/pytest-tap/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     "test_unittest_expected_failure"
   ];
 
-  pythonImportsCheck = 
+  pythonImportsCheck = [
     "pytest_tap"
   ];
 
