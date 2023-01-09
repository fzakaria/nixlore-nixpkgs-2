From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.subarulink: 0.7.2 -> 0.7.4
Date: Mon, 09 Jan 2023 09:58:41 +0000
Message-ID: <209858.patch.1b5a6c707db0@nixpkgs.nixlore.dev>
In-Reply-To: <209858@nixpkgs.nixlore.dev>
References: <209858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209858/commits/1b5a6c707db059319c8f0e23b31ac860bcfc1fc0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/G-Two/subarulink/compare/refs/tags/v0.7.2...v0.7.4

Changelog: https://github.com/G-Two/subarulink/releases/tag/v0.7.4
---
 pkgs/development/python-modules/subarulink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/subarulink/default.nix b/pkgs/development/python-modules/subarulink/default.nix
index 39212659503b..938ec8cfce00 100644
--- a/pkgs/development/python-modules/subarulink/default.nix
+++ b/pkgs/development/python-modules/subarulink/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "subarulink";
-  version = "0.7.2";
+  version = "0.7.4";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "G-Two";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-XHBaExZ0CeLCbMYGJJsDQ1We9zSlt1AYZpP4P/KSaos=";
+    hash = "sha256-668BsoozV4eBl8l7ZJ0X9Saj/Ix7ftclYWT3/LZd2VA=";
   };
 
   propagatedBuildInputs = [
