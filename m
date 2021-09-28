From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.curtsies: 0.3.5 -> 0.3.7
Date: Tue, 28 Sep 2021 05:56:47 +0000
Message-ID: <139689.patch.eb7b4e6eea39@nixpkgs.nixlore.dev>
In-Reply-To: <139689@nixpkgs.nixlore.dev>
References: <139689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139689/commits/eb7b4e6eea39d1ad538c95177442665dd06a0c80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/curtsies/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/curtsies/default.nix b/pkgs/development/python-modules/curtsies/default.nix
index 7b34884e26e2..e8d545a51569 100644
--- a/pkgs/development/python-modules/curtsies/default.nix
+++ b/pkgs/development/python-modules/curtsies/default.nix
@@ -2,10 +2,10 @@
 
 buildPythonPackage rec {
   pname = "curtsies";
-  version = "0.3.5";
+  version = "0.3.7";
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1g8dwafx4vx06isjkn28r3cwb0hw1bv67lgygaz34yk66lrzz1x5";
+    sha256 = "d512b237ea82ab9d7c0c9deea96f685be30e1c122366ee97ede602d1c31989aa";
   };
 
   propagatedBuildInputs = [ blessings cwcwidth ]
