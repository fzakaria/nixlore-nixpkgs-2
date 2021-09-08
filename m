From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] keras, tensorflow, tensorflow-estimator: remove sha256: prefix
Date: Wed, 08 Sep 2021 05:35:19 +0000
Message-ID: <137069.patch.fbb90e026bd0@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/fbb90e026bd0b7d05bdc5d02ff96ec1795bba297
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keras/default.nix           | 2 +-
 .../python-modules/tensorflow-estimator/default.nix         | 2 +-
 pkgs/development/python-modules/tensorflow/default.nix      | 6 +++---
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index 0f5acec5a626..5e2f574bf82d 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit format pname version;
-    sha256 = "sha256:1rrpjhk191h9ksnxvkkaj24nx48nxy08b2p47j0gwacqd9jzajjh";
+    sha256 = "1rrpjhk191h9ksnxvkkaj24nx48nxy08b2p47j0gwacqd9jzajjh";
   };
 
   checkInputs = [
diff --git a/pkgs/development/python-modules/tensorflow-estimator/default.nix b/pkgs/development/python-modules/tensorflow-estimator/default.nix
index dea310cca38e..b3d2d0eb735c 100644
--- a/pkgs/development/python-modules/tensorflow-estimator/default.nix
+++ b/pkgs/development/python-modules/tensorflow-estimator/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "tensorflow_estimator";
     inherit version format;
-    sha256 = "sha256:1zasrzznw9nr42p29ss4fmv95wcvj9f55bxbq1x67nzgk24m4y6g";
+    sha256 = "1zasrzznw9nr42p29ss4fmv95wcvj9f55bxbq1x67nzgk24m4y6g";
   };
 
   propagatedBuildInputs = [ mock numpy absl-py ];
diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index f0bf64e2a87c..d7333156c51c 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -125,7 +125,7 @@ let
       owner = "tensorflow";
       repo = "tensorflow";
       rev = "v${version}";
-      sha256 = "sha256:0736mx2b9q8fzyl523h1qlqmjqbngx36c9fmddzavw09az49bhh7";
+      sha256 = "0736mx2b9q8fzyl523h1qlqmjqbngx36c9fmddzavw09az49bhh7";
     };
 
     # Relax too strict Python packages versions dependencies.
@@ -304,9 +304,9 @@ let
     fetchAttrs = {
       # cudaSupport causes fetch of ncclArchive, resulting in different hashes
       sha256 = if cudaSupport then
-        "sha256:18kid14smhf01ps9kydjrbjpcc82x3h0lxbhw6dlf7bb5qqq6yph"
+        "18kid14smhf01ps9kydjrbjpcc82x3h0lxbhw6dlf7bb5qqq6yph"
       else
-        "sha256:029pn5n1sp3swdxf8ag5lqw02hrjb24gj6w5m8cdpdp0czyv4nxs";
+        "029pn5n1sp3swdxf8ag5lqw02hrjb24gj6w5m8cdpdp0czyv4nxs";
     };
 
     buildAttrs = {
