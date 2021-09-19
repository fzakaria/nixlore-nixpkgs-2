From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.zeroconf: 0.36.4 -> 0.36.5
Date: Sun, 19 Sep 2021 22:16:26 +0000
Message-ID: <138585.patch.08cb1bc837b2@nixpkgs.nixlore.dev>
In-Reply-To: <138585@nixpkgs.nixlore.dev>
References: <138585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138585/commits/08cb1bc837b21cc5b46460e37050c77d08cf1126
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index fed237095946..a81b478d0653 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.36.4";
+  version = "0.36.5";
   format = "setuptools";
   disabled = pythonOlder "3.6";
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = version;
-    sha256 = "sha256-HjS8KwbSir8L0irstoMeSRfeHaq8Kvcwib9wvGdyHEo=";
+    sha256 = "sha256-FMiSxUj+RTJe0vvYzyRTXhuDal/Dnx61pb0rUCbvFS8=";
   };
 
   propagatedBuildInputs = [
