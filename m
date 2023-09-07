From: "neonfuz" <neonfuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.nuitka: 1.1.5 -> 1.8
Date: Thu, 07 Sep 2023 16:08:21 +0000
Message-ID: <253880.patch.86e2504fa1b0@nixpkgs.nixlore.dev>
In-Reply-To: <253880@nixpkgs.nixlore.dev>
References: <253880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253880/commits/86e2504fa1b007148b380aafbea456d81ab8a339
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nuitka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
index ca2272ac1bd5..6229f33d4cda 100644
--- a/pkgs/development/python-modules/nuitka/default.nix
+++ b/pkgs/development/python-modules/nuitka/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "nuitka";
-  version = "1.1.5";
+  version = "1.8";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Nuitka";
     repo = "Nuitka";
     rev = version;
-    hash = "sha256-8eWOcxATVS866nlN39b2VU1CuXAfcn0yQsDweHS2yDU=";
+    hash = "sha256-SsRvgyV5FKe3MuNMACT8WVB51cYxgNjAT9IjvOOI1LA=";
   };
 
   nativeCheckInputs = [ vmprof ];
