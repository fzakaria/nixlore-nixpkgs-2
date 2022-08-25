From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.hahomematic: 2022.8.14 -> 2022.8.15
Date: Thu, 25 Aug 2022 06:55:15 +0000
Message-ID: <188256.patch.855c555b7b4a@nixpkgs.nixlore.dev>
In-Reply-To: <188256@nixpkgs.nixlore.dev>
References: <188256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188256/commits/855c555b7b4a3f5f6c667515d30b5972d5684e70
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hahomematic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
index 888933a709d7..4dd83f11192e 100644
--- a/pkgs/development/python-modules/hahomematic/default.nix
+++ b/pkgs/development/python-modules/hahomematic/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "hahomematic";
-  version = "2022.8.14";
+  version = "2022.8.15";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
