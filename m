From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.plum-py: 0.8.5 -> 0.8.6
Date: Thu, 18 May 2023 20:14:07 +0000
Message-ID: <232703.patch.916f3fdd4d00@nixpkgs.nixlore.dev>
In-Reply-To: <232703@nixpkgs.nixlore.dev>
References: <232703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232703/commits/916f3fdd4d005048825f4eb60f754cf3047d1478
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/dangass/plum/-/compare/0.8.5...0.8.6
---
 pkgs/development/python-modules/plum-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plum-py/default.nix b/pkgs/development/python-modules/plum-py/default.nix
index d6020cabc99f..180449ef883e 100644
--- a/pkgs/development/python-modules/plum-py/default.nix
+++ b/pkgs/development/python-modules/plum-py/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "plum-py";
-  version = "0.8.5";
+  version = "0.8.6";
   disabled = !isPy3k;
 
   src = fetchFromGitLab {
     owner = "dangass";
     repo = "plum";
     rev = version;
-    hash = "sha256-jCZUNT1HpSr0khHsjnxEzN2LCzcDV6W27PjVkwFJHUg=";
+    hash = "sha256-gZSRqijKdjqOZe1+4aeycpCPsh6HC5sRbyVjgK+g4wM=";
   };
 
   postPatch = ''
