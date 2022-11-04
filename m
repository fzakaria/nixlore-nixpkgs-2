From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 89/95] python3Packages.traitlets: 5.4.0 -> 5.5.0
Date: Fri, 04 Nov 2022 07:14:55 +0000
Message-ID: <199470.patch.91c20038751c@nixpkgs.nixlore.dev>
In-Reply-To: <199470@nixpkgs.nixlore.dev>
References: <199470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199470/commits/91c20038751c41e438849792f82e7b1510f3498f
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/traitlets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/traitlets/default.nix b/pkgs/development/python-modules/traitlets/default.nix
index 30bff404032e..928bf1ee8ebd 100644
--- a/pkgs/development/python-modules/traitlets/default.nix
+++ b/pkgs/development/python-modules/traitlets/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "traitlets";
-  version = "5.4.0";
+  version = "5.5.0";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-PyxOQ14nFZL+Q5DxdG6laDbjoID4Tngz8PgB2WE/7Dk=";
+    sha256 = "sha256-sSL5/y8vbBcJ2rKJoFVVvgEch4KOkRwM9AdLhct4Cnk=";
   };
 
   nativeBuildInputs = [ hatchling ];
