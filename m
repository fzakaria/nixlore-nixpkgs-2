From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.imbalanced-learn: 0.9.1 -> 0.10.0
Date: Sun, 11 Dec 2022 22:06:50 +0000
Message-ID: <205688.patch.ff2056569d7f@nixpkgs.nixlore.dev>
In-Reply-To: <205688@nixpkgs.nixlore.dev>
References: <205688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205688/commits/ff2056569d7f71e5f7e3d0e4e702cb7737c68262
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imbalanced-learn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
index 8a53e856b330..e4b294419f3d 100644
--- a/pkgs/development/python-modules/imbalanced-learn/default.nix
+++ b/pkgs/development/python-modules/imbalanced-learn/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "imbalanced-learn";
-  version = "0.9.1";
+  version = "0.10.0";
   disabled = isPy27; # scikit-learn>=0.21 doesn't work on python2
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-ThT3rmB4tauEO3PDebKsULIHRGQV2cJDjIhdbLWv2WI=";
+    sha256 = "sha256-wo5W7Q8HgSMnua/WTVItoyWYxn9Qe3pb/VHlnzXjRUE=";
   };
 
   propagatedBuildInputs = [ scikit-learn ];
