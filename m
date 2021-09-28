From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.WazeRouteCalculator: 0.12 -> 0.13
Date: Tue, 28 Sep 2021 01:07:32 +0000
Message-ID: <139675.patch.ef20d6542a74@nixpkgs.nixlore.dev>
In-Reply-To: <139675@nixpkgs.nixlore.dev>
References: <139675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139675/commits/ef20d6542a749f06ffb458909ca8b6f270202e0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/WazeRouteCalculator/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/WazeRouteCalculator/default.nix b/pkgs/development/python-modules/WazeRouteCalculator/default.nix
index 6da500413f0e..75ebbd9fa438 100644
--- a/pkgs/development/python-modules/WazeRouteCalculator/default.nix
+++ b/pkgs/development/python-modules/WazeRouteCalculator/default.nix
@@ -3,11 +3,11 @@
 
 buildPythonPackage rec {
   pname = "WazeRouteCalculator";
-  version = "0.12";
+  version = "0.13";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "889fe753a530b258bd23def65616666d32c48d93ad8ed211dadf2ed9afcec65b";
+    sha256 = "131f72825689924d3e528dd8fb1a6299be5ba17cfee1075b252d8eef953a7548";
   };
 
   propagatedBuildInputs = [ requests ];
