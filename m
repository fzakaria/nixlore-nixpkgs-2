From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.coredis: 4.14.0 -> 4.15.1
Date: Fri, 18 Aug 2023 07:38:10 +0000
Message-ID: <249897.patch.18afd6303664@nixpkgs.nixlore.dev>
In-Reply-To: <249897@nixpkgs.nixlore.dev>
References: <249897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249897/commits/18afd6303664cde157b4753dee2aac1a1143aded
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alisaifee/coredis/compare/4.14.0...4.15.1

Changelog: https://github.com/alisaifee/coredis/blob/4.15.1/HISTORY.rst
---
 pkgs/development/python-modules/coredis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coredis/default.nix b/pkgs/development/python-modules/coredis/default.nix
index 1e3375b28bd1..eb2c9e5cae9f 100644
--- a/pkgs/development/python-modules/coredis/default.nix
+++ b/pkgs/development/python-modules/coredis/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "coredis";
-  version = "4.14.0";
+  version = "4.15.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "alisaifee";
     repo = pname;
     rev = version;
-    hash = "sha256-pHCQ5dePk2VhYNf/Ka+sovIn2OAVYHnLQhPFVjKmgb4=";
+    hash = "sha256-9nojHufUt53Ovoos4gaR7qh1xN8D1+gJOEyFsOndXJU=";
   };
 
   postPatch = ''
