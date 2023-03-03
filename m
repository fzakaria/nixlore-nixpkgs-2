From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.textual: fix build
Date: Fri, 03 Mar 2023 13:50:22 +0000
Message-ID: <219359.patch.45f34e6d442e@nixpkgs.nixlore.dev>
In-Reply-To: <219359@nixpkgs.nixlore.dev>
References: <219359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219359/commits/45f34e6d442e48ed2344aca42e92e93c19829f98
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textual/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
index e983b4e56d10..c7b94c49947b 100644
--- a/pkgs/development/python-modules/textual/default.nix
+++ b/pkgs/development/python-modules/textual/default.nix
@@ -65,11 +65,6 @@ buildPythonPackage rec {
     time-machine
   ];
 
-  disabledTestPaths = [
-    # snapshot tests require syrupy<4
-    "tests/snapshot_tests/test_snapshots.py"
-  ];
-
   pythonImportsCheck = [
     "textual"
   ];
