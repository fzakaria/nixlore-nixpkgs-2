From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.pyupgrade: 3.3.2 -> 3.4.0
Date: Fri, 28 Apr 2023 11:04:24 +0000
Message-ID: <228718.patch.3003d2517c2a@nixpkgs.nixlore.dev>
In-Reply-To: <228718@nixpkgs.nixlore.dev>
References: <228718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228718/commits/3003d2517c2ada60c28aa4419b1e683b586b86e0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/asottile/pyupgrade/compare/v3.3.2...v3.4.0
---
 pkgs/development/python-modules/pyupgrade/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyupgrade/default.nix b/pkgs/development/python-modules/pyupgrade/default.nix
index e63baf04224a..e90ef812155c 100644
--- a/pkgs/development/python-modules/pyupgrade/default.nix
+++ b/pkgs/development/python-modules/pyupgrade/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "pyupgrade";
-  version = "3.3.2";
+  version = "3.4.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "asottile";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-iLu9p4iKqgrUGEOJoLemN34CrX28hEDy+BNwvqypqD0=";
+    hash = "sha256-HxtjqZsYG8Xp9WcJWVkYy7gYJ1WvdVztd5zqZObJ1rw=";
   };
 
   propagatedBuildInputs = [
