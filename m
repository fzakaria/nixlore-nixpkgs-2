From: "Wesley Bowman" <wesley@channable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.google_api_core: 1.20.0 -> 1.21.0
Date: Thu, 16 Jul 2020 07:01:21 +0000
Message-ID: <93231.patch.6d2ebc25d9ee@nixpkgs.nixlore.dev>
In-Reply-To: <93231@nixpkgs.nixlore.dev>
References: <93231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93231/commits/6d2ebc25d9eeb520edfae804553bdeec48c94463
X-GitHub-Login: wesleybowman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google_api_core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google_api_core/default.nix b/pkgs/development/python-modules/google_api_core/default.nix
index 233ba6ff0cbd..39510d4c3f02 100644
--- a/pkgs/development/python-modules/google_api_core/default.nix
+++ b/pkgs/development/python-modules/google_api_core/default.nix
@@ -5,12 +5,12 @@
 
 buildPythonPackage rec {
   pname = "google-api-core";
-  version = "1.20.0";
+  version = "1.21.0";
   disabled = isPy27; # google namespace no longer works on python2
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "eec2c302b50e6db0c713fb84b71b8d75cfad5dc6d4dffc78e9f69ba0008f5ede";
+    sha256 = "1xhlgc0jv2a39yij6264rwzdwnvc9p98hjbhwamxs1l40qsa9agy";
   };
 
   propagatedBuildInputs = [
