From: "Berk Ozkutuk" <ozkutuk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3Packages.flask: 2.1.3 -> 2.2.2
Date: Sat, 03 Sep 2022 12:17:04 +0000
Message-ID: <189590.patch.ad3c038fa581@nixpkgs.nixlore.dev>
In-Reply-To: <189590@nixpkgs.nixlore.dev>
References: <189590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189590/commits/ad3c038fa5813224ad3de21ebb3b73dd5efe2b19
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask/default.nix b/pkgs/development/python-modules/flask/default.nix
index 760c3ee671ae..7f0ac90533c2 100644
--- a/pkgs/development/python-modules/flask/default.nix
+++ b/pkgs/development/python-modules/flask/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "flask";
-  version = "2.1.3";
+  version = "2.2.2";
 
   src = fetchPypi {
     pname = "Flask";
     inherit version;
-    sha256 = "sha256-FZcuUBffBXXD1sCQuhaLbbkCWeYgrI1+qBOjlrrVtss=";
+    sha256 = "sha256-ZCxFDRnErUgvlnKb0qj20yVUqh4jH09rTn5SZLFsyis=";
   };
 
   propagatedBuildInputs = [
