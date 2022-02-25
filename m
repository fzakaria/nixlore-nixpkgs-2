From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aiolyric: fix syntax
Date: Fri, 25 Feb 2022 03:44:19 +0000
Message-ID: <161771.patch.9db2e932c3a1@nixpkgs.nixlore.dev>
In-Reply-To: <161771@nixpkgs.nixlore.dev>
References: <161771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161771/commits/9db2e932c3a105da262732caf8dc0e5f87497ed9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiolyric/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiolyric/default.nix b/pkgs/development/python-modules/aiolyric/default.nix
index cdff27599251..855748f665cf 100644
--- a/pkgs/development/python-modules/aiolyric/default.nix
+++ b/pkgs/development/python-modules/aiolyric/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   disabledTests = [
     # AssertionError, https://github.com/timmo001/aiolyric/issues/5
     "test_location"
-  ]
+  ];
 
   pythonImportsCheck = [
     "aiolyric"
