From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] python3Packages.dask-gateway: 2022.6.1 -> 2023.1.1
Date: Tue, 17 Jan 2023 09:31:15 +0000
Message-ID: <211210.patch.0ab7681f0417@nixpkgs.nixlore.dev>
In-Reply-To: <211210@nixpkgs.nixlore.dev>
References: <211210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211210/commits/0ab7681f04178550af840aa2e027d018f8dd7904
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask/dask-gateway/compare/refs/tags/2022.6.1...2023.1.1
---
 pkgs/development/python-modules/dask-gateway/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dask-gateway/default.nix b/pkgs/development/python-modules/dask-gateway/default.nix
index a9dae9638b93..af38853ef2c8 100644
--- a/pkgs/development/python-modules/dask-gateway/default.nix
+++ b/pkgs/development/python-modules/dask-gateway/default.nix
@@ -10,14 +10,14 @@
 buildPythonPackage rec {
   pname = "dask-gateway";
   # update dask-gateway lock step with dask-gateway-server
-  version = "2022.6.1";
+  version = "2023.1.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "dask";
     repo = "dask-gateway";
     rev = "refs/tags/${version}";
-    hash = "sha256-PsagZdEPpeuZH9hFL98xB5z6zOdd4Cx/skGQ0eOYkCA=";
+    hash = "sha256-+YCHIfNq8E2rXO8b91Q1D21dVzNWnJZIKZeY4AETa7s=";
   };
 
   sourceRoot = "source/dask-gateway";
