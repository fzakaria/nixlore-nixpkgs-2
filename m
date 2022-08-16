From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pymavlink: 2.4.31 -> 2.4.33
Date: Tue, 16 Aug 2022 20:24:37 +0000
Message-ID: <187021.patch.d0545e25a4dc@nixpkgs.nixlore.dev>
In-Reply-To: <187021@nixpkgs.nixlore.dev>
References: <187021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187021/commits/d0545e25a4dc33e39806cd934bdb02ba6da7f816
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymavlink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymavlink/default.nix b/pkgs/development/python-modules/pymavlink/default.nix
index 44abf56e7e47..2356ffac06ac 100644
--- a/pkgs/development/python-modules/pymavlink/default.nix
+++ b/pkgs/development/python-modules/pymavlink/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "pymavlink";
-  version = "2.4.31";
+  version = "2.4.33";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-p7cvwMpW1fS9Ml72vsD9L35wqPjtsQHW5lclw5SJ4P0=";
+    sha256 = "sha256-YGoKKcKSGTTowNlrT8Vxo8jYM2GwoQCj+qIsx3/HwxM=";
   };
 
   propagatedBuildInputs = [ future lxml ];
