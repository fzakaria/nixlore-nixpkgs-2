From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.trimesh: 3.8.10 -> 3.8.11
Date: Thu, 15 Oct 2020 08:59:27 +0000
Message-ID: <100567.patch.6bb95a443a0f@nixpkgs.nixlore.dev>
In-Reply-To: <100567@nixpkgs.nixlore.dev>
References: <100567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100567/commits/6bb95a443a0fdfa8dd9b83542ecabcad7432b698
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trimesh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trimesh/default.nix b/pkgs/development/python-modules/trimesh/default.nix
index 484fee26dacc..ed9e1e06e3f4 100644
--- a/pkgs/development/python-modules/trimesh/default.nix
+++ b/pkgs/development/python-modules/trimesh/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "trimesh";
-  version = "3.8.10";
+  version = "3.8.11";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "24fb0f7f8b8745e181b215a294eb1b22acd3e739d757892394d4c32f74e5c069";
+    sha256 = "790b4804227825a985189e0788cf57dbfcf1ee39f30f767176722ad572da27de";
   };
 
   propagatedBuildInputs = [ numpy ];
