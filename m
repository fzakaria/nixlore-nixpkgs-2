From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.kbcstorage: 0.4.1 -> 0.5.0
Date: Sat, 25 Feb 2023 06:34:29 +0000
Message-ID: <218172.patch.1c3af67db346@nixpkgs.nixlore.dev>
In-Reply-To: <218172@nixpkgs.nixlore.dev>
References: <218172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218172/commits/1c3af67db3464ff2c7fc625bb0f280dc576be6ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kbcstorage/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/kbcstorage/default.nix b/pkgs/development/python-modules/kbcstorage/default.nix
index 057f5f76a9f9..fa984230a96d 100644
--- a/pkgs/development/python-modules/kbcstorage/default.nix
+++ b/pkgs/development/python-modules/kbcstorage/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
     pname = "sapi-python-client";
-    version = "0.4.1";
+    version = "0.5.0";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "keboola";
       repo = pname;
-      rev  = version;
-      sha256 = "189dzj06vzp7366h2qsfvbjmw9qgl7jbp8syhynn9yvrjqp4k8h3";
+      rev = "refs/tags/${version}";
+      sha256 = "sha256-79v9quhzeNRXcm6Z7BhD76lTZtw+Z0T1yK3zhrdreXw=";
     };
 
     SETUPTOOLS_SCM_PRETEND_VERSION = version;
