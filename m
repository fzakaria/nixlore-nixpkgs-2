From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ecdsa: 0.15 -> 0.16.0
Date: Thu, 12 Nov 2020 15:36:06 +0000
Message-ID: <103616.patch.bc3c4f708b2a@nixpkgs.nixlore.dev>
In-Reply-To: <103616@nixpkgs.nixlore.dev>
References: <103616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103616/commits/bc3c4f708b2aa978d046479ecc44af165b39d240
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ecdsa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ecdsa/default.nix b/pkgs/development/python-modules/ecdsa/default.nix
index 0f224bd8ab0b..9f0da16b1d85 100644
--- a/pkgs/development/python-modules/ecdsa/default.nix
+++ b/pkgs/development/python-modules/ecdsa/default.nix
@@ -7,11 +7,11 @@
 
 buildPythonPackage rec {
   pname = "ecdsa";
-  version = "0.15";
+  version = "0.16.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "8f12ac317f8a1318efa75757ef0a651abe12e51fc1af8838fb91079445227277";
+    sha256 = "14nqmlkb4yxdqnwx54xr55k0midg8wfv8q6i6fzfklly7s2nlk29";
   };
 
   propagatedBuildInputs = [ six ];
