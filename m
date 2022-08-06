From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyipma: 2.1.5 -> 3.0.0
Date: Sat, 06 Aug 2022 04:52:56 +0000
Message-ID: <185361.patch.1d253f97ca20@nixpkgs.nixlore.dev>
In-Reply-To: <185361@nixpkgs.nixlore.dev>
References: <185361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185361/commits/1d253f97ca201802da0fac9f3ff66e2d8de26813
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyipma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyipma/default.nix b/pkgs/development/python-modules/pyipma/default.nix
index b34c4838cb8d..83e09317661f 100644
--- a/pkgs/development/python-modules/pyipma/default.nix
+++ b/pkgs/development/python-modules/pyipma/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "pyipma";
-  version = "2.1.5";
+  version = "3.0.0";
   disabled = pythonOlder "3.7";
 
   # Request for GitHub releases, https://github.com/dgomes/pyipma/issues/10
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0hq5dasqpsn64x2sf6a28hdmysygmcdq4in6s08w97jfvwc6xmym";
+    sha256 = "sha256-LfnatA8CimHIXH3f3T4PatDBIEhh6vlQtI080iu8UEg=";
   };
 
   propagatedBuildInputs = [
