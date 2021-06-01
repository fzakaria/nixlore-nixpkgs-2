From: "Rakesh Gupta" <50867187+Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update default.nix
Date: Tue, 01 Jun 2021 11:21:43 +0000
Message-ID: <125202.patch.da96817564f1@nixpkgs.nixlore.dev>
In-Reply-To: <125202@nixpkgs.nixlore.dev>
References: <125202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125202/commits/da96817564f125b94ce7e51e311c8b6464d87d62
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keras-tuner/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/keras-tuner/default.nix b/pkgs/development/python-modules/keras-tuner/default.nix
index 3fd77a8817d5..ec07c9bd4f1a 100644
--- a/pkgs/development/python-modules/keras-tuner/default.nix
+++ b/pkgs/development/python-modules/keras-tuner/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , pytestCheckHook
 , colorama
-, scikitlearn
+, scikit-learn
 , future
 , tqdm
 , scipy
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     colorama
-    scikitlearn
+    scikit-learn
     future
     tqdm
     scipy
