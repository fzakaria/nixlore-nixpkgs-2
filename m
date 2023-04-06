From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyrainbird: 2.0.0 -> 2.0.1
Date: Thu, 06 Apr 2023 11:29:26 +0000
Message-ID: <224980.patch.ae672bd356ee@nixpkgs.nixlore.dev>
In-Reply-To: <224980@nixpkgs.nixlore.dev>
References: <224980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224980/commits/ae672bd356eea23c3a3de772a63d9e6677b5ce3c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/pyrainbird/compare/refs/tags/2.0.0...2.0.1

Changelog: https://github.com/allenporter/pyrainbird/releases/tag/2.0.1
---
 pkgs/development/python-modules/pyrainbird/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyrainbird/default.nix b/pkgs/development/python-modules/pyrainbird/default.nix
index 8d9c546213f8..4b082e22d61d 100644
--- a/pkgs/development/python-modules/pyrainbird/default.nix
+++ b/pkgs/development/python-modules/pyrainbird/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "pyrainbird";
-  version = "2.0.0";
+  version = "2.0.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "allenporter";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-fQHWamtGA1Cz/9Hbxbns5lDd08Q01nIvaMXp9PWrelM=";
+    hash = "sha256-ssm/nFciUeWexgsKUpF4qZHz/grG8OYJV7roBAjMsac=";
   };
 
   postPatch = ''
