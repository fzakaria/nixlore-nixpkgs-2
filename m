From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python310Packages.wiffi: 1.1.0 -> 1.1.2
Date: Tue, 07 Feb 2023 15:34:00 +0000
Message-ID: <215140.patch.f6486cc98763@nixpkgs.nixlore.dev>
In-Reply-To: <215140@nixpkgs.nixlore.dev>
References: <215140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215140/commits/f6486cc987638eca002f2b5f615758ae44fd0298
X-GitHub-Login: simensen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mampfes/python-wiffi/compare/refs/tags/1.1.0...1.1.2

Changelog: https://github.com/mampfes/python-wiffi/blob/1.1.2/HISTORY.md
---
 pkgs/development/python-modules/wiffi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wiffi/default.nix b/pkgs/development/python-modules/wiffi/default.nix
index 15c5eaa81dff..208265ba9a3b 100644
--- a/pkgs/development/python-modules/wiffi/default.nix
+++ b/pkgs/development/python-modules/wiffi/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "wiffi";
-  version = "1.1.0";
+  version = "1.1.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "mampfes";
     repo = "python-wiffi";
     rev = "refs/tags/${version}";
-    hash = "sha256-XCSJjRQ/ErNQJcPR496KEhUJogRj0zJhUFgmgZoVilQ=";
+    hash = "sha256-pnbzJxq8K947Yg54LysPPho6IRKf0cc+szTETgyzFao=";
   };
 
   propagatedBuildInputs = [
