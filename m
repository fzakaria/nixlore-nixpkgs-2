From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.appthreat-vulnerability-db: 5.1.3 -> 5.1.4
Date: Thu, 09 Mar 2023 10:23:05 +0000
Message-ID: <220321.patch.0e1aec56d354@nixpkgs.nixlore.dev>
In-Reply-To: <220321@nixpkgs.nixlore.dev>
References: <220321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220321/commits/0e1aec56d35468d80dbb1db4576402c74a29fcf2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AppThreat/vulnerability-db/compare/refs/tags/v5.1.3...v5.1.4

Changelog: https://github.com/AppThreat/vulnerability-db/releases/tag/v5.1.4
---
 .../python-modules/appthreat-vulnerability-db/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index 74a1668fdc6d..eb1a5bdf50aa 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "appthreat-vulnerability-db";
-  version = "5.1.3";
+  version = "5.1.4";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "AppThreat";
     repo = "vulnerability-db";
     rev = "refs/tags/v${version}";
-    hash = "sha256-oUGcHBN4e3lhOya2t+QLyLra+9b8+BNHlSkah7tqzeI=";
+    hash = "sha256-IOQyQ78u9Pr27UKchjSqzCl47UajknI8MYZZy2DheSk=";
   };
 
   postPatch = ''
