From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.zwave-js-server-python: 0.49.0 -> 0.50.1
Date: Thu, 24 Aug 2023 07:24:29 +0000
Message-ID: <251107.patch.edab8340cb6e@nixpkgs.nixlore.dev>
In-Reply-To: <251107@nixpkgs.nixlore.dev>
References: <251107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251107/commits/edab8340cb6e33fa8520bda04ac07341172564be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/zwave-js-server-python/compare/refs/tags/0.49.0...0.50.1

Changelog: https://github.com/home-assistant-libs/zwave-js-server-python/releases/tag/0.50.1
---
 .../python-modules/zwave-js-server-python/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zwave-js-server-python/default.nix b/pkgs/development/python-modules/zwave-js-server-python/default.nix
index 7c9de5a6fbef9..1ea8b2684e74c 100644
--- a/pkgs/development/python-modules/zwave-js-server-python/default.nix
+++ b/pkgs/development/python-modules/zwave-js-server-python/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "zwave-js-server-python";
-  version = "0.49.0";
+  version = "0.50.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "home-assistant-libs";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-6CN2Smwm693RUuRUdqrNKa7j2I3pjmR+QoPfpjti+h8=";
+    hash = "sha256-j0UjGvKhqyyg6R/KMTt3BDMPKPDFJGnHOsnHDH6JnPQ=";
   };
 
   propagatedBuildInputs = [
