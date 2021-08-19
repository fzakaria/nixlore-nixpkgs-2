From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hijri-converter: 2.1.3 -> 2.2.0
Date: Thu, 19 Aug 2021 22:06:55 +0000
Message-ID: <134891.patch.faa7f88ceb4f@nixpkgs.nixlore.dev>
In-Reply-To: <134891@nixpkgs.nixlore.dev>
References: <134891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134891/commits/faa7f88ceb4f599641b2348c084102aa59797863
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hijri-converter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hijri-converter/default.nix b/pkgs/development/python-modules/hijri-converter/default.nix
index e9ce708b2cba..ad94eb12c1e8 100644
--- a/pkgs/development/python-modules/hijri-converter/default.nix
+++ b/pkgs/development/python-modules/hijri-converter/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
   pname = "hijri-converter";
-  version = "2.1.3";
+  version = "2.2.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1cq67v0fjk7cd8kbppg2kl31a5i6jm8qrkcdqxx6vxwmx65l68ks";
+    sha256 = "0q7i908ds1k79mi8g5dsjzlaa1y8h6z3j73amxil29c4r0qmz6nv";
   };
 
   checkInputs = [ pytestCheckHook ];
