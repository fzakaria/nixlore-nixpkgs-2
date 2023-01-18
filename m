From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.trove-classifiers: 2022.12.22 -> 2023.1.12
Date: Wed, 18 Jan 2023 23:14:52 +0000
Message-ID: <211473.patch.1ac1ac2a80c0@nixpkgs.nixlore.dev>
In-Reply-To: <211473@nixpkgs.nixlore.dev>
References: <211473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211473/commits/1ac1ac2a80c026f123b3b08dd12b4d15f0c5302c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pypa/trove-classifiers/releases/tag/2023.1.12
---
 pkgs/development/python-modules/trove-classifiers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trove-classifiers/default.nix b/pkgs/development/python-modules/trove-classifiers/default.nix
index c8e99f7971ec..7a266ca7259b 100644
--- a/pkgs/development/python-modules/trove-classifiers/default.nix
+++ b/pkgs/development/python-modules/trove-classifiers/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "trove-classifiers";
-  version = "2022.12.22";
+  version = "2023.1.12";
 
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-/g/j8IWYcWGu4qWoU8fMfN9kUVxZZdV62Wj92Mw7A2I=";
+    hash = "sha256-66Rg2DJg/PNkjXyKy/IgQ0T9eF+JD7rstoZKf7nwaS4=";
   };
 
   nativeBuildInputs = [
