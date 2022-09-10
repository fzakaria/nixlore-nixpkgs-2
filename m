From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.pylitterbot: 2022.8.2 -> 2022.9.2
Date: Sat, 10 Sep 2022 09:52:02 +0000
Message-ID: <190657.patch.5726e2ba323b@nixpkgs.nixlore.dev>
In-Reply-To: <190657@nixpkgs.nixlore.dev>
References: <190657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190657/commits/5726e2ba323b13ac67bbe8e19794da8739e9e70b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/natekspencer/pylitterbot/releases/tag/2022.9.0
https://github.com/natekspencer/pylitterbot/releases/tag/2022.9.1
https://github.com/natekspencer/pylitterbot/releases/tag/2022.9.2
---
 pkgs/development/python-modules/pylitterbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylitterbot/default.nix b/pkgs/development/python-modules/pylitterbot/default.nix
index accbf6761a6f..93c5fb3b2684 100644
--- a/pkgs/development/python-modules/pylitterbot/default.nix
+++ b/pkgs/development/python-modules/pylitterbot/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pylitterbot";
-  version = "2022.8.2";
+  version = "2022.9.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "natekspencer";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-TfPixJr5CmEUZHSg8VLlmRZbF53F95DTVuiCgJ8dTcE=";
+    hash = "sha256-iGif349AhrqcJnaZZdGc7x4KD7u4oStmKWxIY/knMww=";
   };
 
   nativeBuildInputs = [
