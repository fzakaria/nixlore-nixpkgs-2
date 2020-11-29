From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.b2sdk: 1.1.4 -> 1.2.0
Date: Sun, 29 Nov 2020 18:48:42 +0000
Message-ID: <105390.patch.72e1b3c6a59c@nixpkgs.nixlore.dev>
In-Reply-To: <105390@nixpkgs.nixlore.dev>
References: <105390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105390/commits/72e1b3c6a59cc3e59ceb3b4141b797c04104e6ba
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/b2sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/b2sdk/default.nix b/pkgs/development/python-modules/b2sdk/default.nix
index 7dfce0d75c52..0f0df7dafab3 100644
--- a/pkgs/development/python-modules/b2sdk/default.nix
+++ b/pkgs/development/python-modules/b2sdk/default.nix
@@ -3,13 +3,13 @@
 
 buildPythonPackage rec {
   pname = "b2sdk";
-  version = "1.1.4";
+  version = "1.2.0";
 
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0g527qdda105r5g9yjh4lxzlmz34m2bdz8dydqqy09igdsmiyi9j";
+    sha256 = "jkb/nUepuQ2Lm+qxlp/PSSAwCwLiDmvwdFvgTgnopv8=";
   };
 
   pythonImportsCheck = [ "b2sdk" ];
