From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.fsspec: 2023.4.0 -> 2023.6.0
Date: Mon, 14 Aug 2023 09:36:12 +0000
Message-ID: <249085.patch.e1c68b14a92d@nixpkgs.nixlore.dev>
In-Reply-To: <249085@nixpkgs.nixlore.dev>
References: <249085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249085/commits/e1c68b14a92d7e01851344512997a96f7ce9431b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fsspec/filesystem_spec/compare/2023.4.0...2023.6.0

Changelog: https://github.com/fsspec/filesystem_spec/raw/2023.6.0/docs/source/changelog.rst
---
 pkgs/development/python-modules/fsspec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fsspec/default.nix b/pkgs/development/python-modules/fsspec/default.nix
index e158692e9af7..6a21b1ae3568 100644
--- a/pkgs/development/python-modules/fsspec/default.nix
+++ b/pkgs/development/python-modules/fsspec/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage rec {
   pname = "fsspec";
-  version = "2023.4.0";
+  version = "2023.6.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     owner = "fsspec";
     repo = "filesystem_spec";
     rev = version;
-    hash = "sha256-qkvhmXJNxA8v+kbZ6ulxJAQr7ReQpb+JkbhOUnL59KM=";
+    hash = "sha256-YIAKEyhZqnqHkWAP2skrPXRw4fJzm1flO95LL7CwpBU=";
   };
 
   propagatedBuildInputs = [
