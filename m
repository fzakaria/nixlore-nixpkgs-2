From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.vyper: 0.2.8 -> 0.2.10
Date: Wed, 17 Feb 2021 23:06:20 +0000
Message-ID: <113529.patch.b1b9b9214c3f@nixpkgs.nixlore.dev>
In-Reply-To: <113529@nixpkgs.nixlore.dev>
References: <113529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113529/commits/b1b9b9214c3f4e4c3ff4c3be45fb21da7760927d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vyper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
index 81ee04edf088..f119906fb6d6 100644
--- a/pkgs/development/compilers/vyper/default.nix
+++ b/pkgs/development/compilers/vyper/default.nix
@@ -14,11 +14,11 @@ in
 
 buildPythonPackage rec {
   pname = "vyper";
-  version = "0.2.8";
+  version = "0.2.10";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0d9fv630ayd1989qnklldh08vksa2lf0r06lm914qy5r5cvbl1v2";
+    sha256 = "474e0225bbfde86df0d16cb1203610c9dc7b950d5a2984121ff42b8f342628e3";
   };
 
   nativeBuildInputs = [ pytestrunner ];
