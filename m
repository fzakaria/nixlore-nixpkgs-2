From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python311Packages.hahomematic: 2023.8.5 -> 2023.8.6
Date: Tue, 08 Aug 2023 07:53:22 +0000
Message-ID: <247885.patch.57364435d10b@nixpkgs.nixlore.dev>
In-Reply-To: <247885@nixpkgs.nixlore.dev>
References: <247885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247885/commits/57364435d10b1f8de473b50d2e5c0c901ca52086
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danielperna84/hahomematic/compare/refs/tags/2023.8.5...2023.8.6

Changelog: https://github.com/danielperna84/hahomematic/releases/tag/2023.8.6
---
 pkgs/development/python-modules/hahomematic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
index d0dccbdd3ff9..defff03d5aec 100644
--- a/pkgs/development/python-modules/hahomematic/default.nix
+++ b/pkgs/development/python-modules/hahomematic/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "hahomematic";
-  version = "2023.8.5";
+  version = "2023.8.6";
   format = "pyproject";
 
   disabled = pythonOlder "3.11";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "danielperna84";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-CBGbCz2VMQlCcm9tdwKJ6XOjN8uB4v9f84tgs2YEBz4=";
+    hash = "sha256-vwNvTgXahlav3DnHgT3LbPd9gQ+f4vG12BCSc7J48H0=";
   };
 
   nativeBuildInputs = [
