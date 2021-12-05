From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.notebook: 6.4.4 -> 6.4.6
Date: Sun, 05 Dec 2021 09:40:23 +0000
Message-ID: <148685.patch.0523ed5b867e@nixpkgs.nixlore.dev>
In-Reply-To: <148685@nixpkgs.nixlore.dev>
References: <148685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148685/commits/0523ed5b867efee1c7fd7693935f097b24901944
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notebook/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
index 42b9bfe382af..84a444bbe35f 100644
--- a/pkgs/development/python-modules/notebook/default.nix
+++ b/pkgs/development/python-modules/notebook/default.nix
@@ -27,12 +27,12 @@
 
 buildPythonPackage rec {
   pname = "notebook";
-  version = "6.4.4";
+  version = "6.4.6";
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "26b0095c568e307a310fd78818ad8ebade4f00462dada4c0e34cbad632b9085d";
+    sha256 = "sha256-e833m9HNpTRzW9mDDSy+2rTuNNj+HfbnuUazqrCQK6M=";
   };
 
   LC_ALL = "en_US.utf8";
