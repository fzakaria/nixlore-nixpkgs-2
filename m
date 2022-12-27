From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.ghrepo-stats: 0.3.1 -> 0.4.0
Date: Tue, 27 Dec 2022 21:14:33 +0000
Message-ID: <208021.patch.ea69fe428f0e@nixpkgs.nixlore.dev>
In-Reply-To: <208021@nixpkgs.nixlore.dev>
References: <208021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208021/commits/ea69fe428f0e0d08c2d16eb2db9c54cb24c22cc6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mrbean-bremen/ghrepo-stats/compare/v0.3.1...v0.4.0

Changelog: https://github.com/mrbean-bremen/ghrepo-stats/blob/v0.4.0/CHANGES.md
---
 pkgs/development/python-modules/ghrepo-stats/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ghrepo-stats/default.nix b/pkgs/development/python-modules/ghrepo-stats/default.nix
index 71bbf47c15ef..154700e89af2 100644
--- a/pkgs/development/python-modules/ghrepo-stats/default.nix
+++ b/pkgs/development/python-modules/ghrepo-stats/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "ghrepo-stats";
-  version = "0.3.1";
+  version = "0.4.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "mrbean-bremen";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-W6RhVnMuOgB4GNxczx3UlSeq0RWIM7yISKEvpnrE9uk=";
+    hash = "sha256-KFjqHrN0prcqu3wEPZpa7rLfuD0X/DN7BMo4zcHNmYo=";
   };
 
   propagatedBuildInputs = [
