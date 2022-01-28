From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pony: 0.7.15rc1 -> 0.7.16
Date: Fri, 28 Jan 2022 16:19:04 +0000
Message-ID: <157163.patch.951770cbbc38@nixpkgs.nixlore.dev>
In-Reply-To: <157163@nixpkgs.nixlore.dev>
References: <157163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157163/commits/951770cbbc38fee37ae2b744936b0353d5b259fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pony/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pony/default.nix b/pkgs/development/python-modules/pony/default.nix
index 27c35abe5739..4cea071d2772 100644
--- a/pkgs/development/python-modules/pony/default.nix
+++ b/pkgs/development/python-modules/pony/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "pony";
-  version = "0.7.15rc1";
+  version = "0.7.16";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "ponyorm";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-EoMpVvPCwxJbNPoeF73djcaQ4lY9jRx5nJYR2A2LXoQ=";
+    hash = "sha256-yATIsX2nKsW5DBwg9/LznQqf+XPY3q46WZut18Sr0v0=";
   };
 
   checkInputs = [
