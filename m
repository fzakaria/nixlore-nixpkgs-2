From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python311Packages.hahomematic: 2023.8.6 -> 2023.8.7
Date: Tue, 08 Aug 2023 07:53:23 +0000
Message-ID: <247885.patch.7a79425cdc9e@nixpkgs.nixlore.dev>
In-Reply-To: <247885@nixpkgs.nixlore.dev>
References: <247885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247885/commits/7a79425cdc9e036260507ee675f153af2dcaa803
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danielperna84/hahomematic/compare/refs/tags/2023.8.6...2023.8.7

Changelog: https://github.com/danielperna84/hahomematic/releases/tag/2023.8.7
---
 pkgs/development/python-modules/hahomematic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
index defff03d5aec..446b150049b4 100644
--- a/pkgs/development/python-modules/hahomematic/default.nix
+++ b/pkgs/development/python-modules/hahomematic/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "hahomematic";
-  version = "2023.8.6";
+  version = "2023.8.7";
   format = "pyproject";
 
   disabled = pythonOlder "3.11";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "danielperna84";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-vwNvTgXahlav3DnHgT3LbPd9gQ+f4vG12BCSc7J48H0=";
+    hash = "sha256-et7ivGIXKyjgJK89MBnfHglq7IfiqWCsklyoAn1VK+o=";
   };
 
   nativeBuildInputs = [
