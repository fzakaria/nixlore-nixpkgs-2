From: "Wesley Bowman" <wesley@channable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.google_auth: 1.17.0 -> 1.19.0
Date: Thu, 16 Jul 2020 07:01:22 +0000
Message-ID: <93231.patch.85e8cc51e3a1@nixpkgs.nixlore.dev>
In-Reply-To: <93231@nixpkgs.nixlore.dev>
References: <93231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93231/commits/85e8cc51e3a181403946e4e24e543b56f02d19b9
X-GitHub-Login: wesleybowman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google_auth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google_auth/default.nix b/pkgs/development/python-modules/google_auth/default.nix
index 240804e8080a..2e6b916e569c 100644
--- a/pkgs/development/python-modules/google_auth/default.nix
+++ b/pkgs/development/python-modules/google_auth/default.nix
@@ -17,11 +17,11 @@
 
 buildPythonPackage rec {
   pname = "google-auth";
-  version = "1.17.0";
+  version = "1.19.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2f35b33801a41e4115cd93ff0aeb152f383edc0e27277ae28be2dccf238611b9";
+    sha256 = "0hpq468k3myy5mlhndsdnjvkpgnkcv1bd0ivsgjigmi6s1vvkyzf";
   };
 
   propagatedBuildInputs = [ six pyasn1-modules cachetools rsa setuptools ];
