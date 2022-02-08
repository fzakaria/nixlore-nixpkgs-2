From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python39Packages.pyopenssl: 21.0.0 -> 22.0.0
Date: Tue, 08 Feb 2022 15:30:05 +0000
Message-ID: <158636.patch.fc01c370172e@nixpkgs.nixlore.dev>
In-Reply-To: <158636@nixpkgs.nixlore.dev>
References: <158636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158636/commits/fc01c370172ec71a61154331370cef05016453ea
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopenssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopenssl/default.nix b/pkgs/development/python-modules/pyopenssl/default.nix
index 5d7a008665e4..e4655082af92 100644
--- a/pkgs/development/python-modules/pyopenssl/default.nix
+++ b/pkgs/development/python-modules/pyopenssl/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "pyopenssl";
-  version = "21.0.0";
+  version = "22.0.0";
 
   src = fetchPypi {
     pname = "pyOpenSSL";
     inherit version;
-    sha256 = "5e2d8c5e46d0d865ae933bef5230090bdaf5506281e9eec60fa250ee80600cb3";
+    sha256 = "sha256-ZgsbFCWqxKG+odlBaKhdmfCzFEyGndQ5DSdinQCH8b8=";
   };
 
   outputs = [ "out" "dev" ];
