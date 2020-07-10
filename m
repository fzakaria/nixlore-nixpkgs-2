From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.awkward: 0.12.21 -> 0.12.22
Date: Fri, 10 Jul 2020 07:40:55 +0000
Message-ID: <92834.patch.cb43d44ea682@nixpkgs.nixlore.dev>
In-Reply-To: <92834@nixpkgs.nixlore.dev>
References: <92834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92834/commits/cb43d44ea682c6d6cc2ad9e489dcc485cd939421
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awkward/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
index 10e8355297cf..fe0c7a88291d 100644
--- a/pkgs/development/python-modules/awkward/default.nix
+++ b/pkgs/development/python-modules/awkward/default.nix
@@ -10,11 +10,11 @@
 
 buildPythonPackage rec {
   pname = "awkward";
-  version = "0.12.21";
+  version = "0.12.22";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1253f1d85bda79a45d209ea467e4ba6fcaa5354c317c194945dc354a259f5aa8";
+    sha256 = "0hqcf842lsy6ayqb9h87qq3ih3rpyb6n89vb8ar51haciic96p8q";
   };
 
   nativeBuildInputs = [ pytestrunner ];
