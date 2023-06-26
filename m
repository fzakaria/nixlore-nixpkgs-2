From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.restview: add nh3 as input for the tests
Date: Mon, 26 Jun 2023 06:34:19 +0000
Message-ID: <239872.patch.ee49e61bc8eb@nixpkgs.nixlore.dev>
In-Reply-To: <239872@nixpkgs.nixlore.dev>
References: <239872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239872/commits/ee49e61bc8ebccacb546574dcf6c7f1e2ad97fc3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/restview/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/restview/default.nix b/pkgs/development/python-modules/restview/default.nix
index 43e877686beb..1805c3b1f428 100644
--- a/pkgs/development/python-modules/restview/default.nix
+++ b/pkgs/development/python-modules/restview/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , docutils
+, nh3
 , readme_renderer
 , packaging
 , pygments
@@ -29,6 +30,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    nh3
     pytestCheckHook
   ];
 
