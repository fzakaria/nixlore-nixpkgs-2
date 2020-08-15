From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docker: 4.2.0 -> 4.3.0
Date: Sat, 15 Aug 2020 18:28:19 +0000
Message-ID: <95516.patch.6099fcffab82@nixpkgs.nixlore.dev>
In-Reply-To: <95516@nixpkgs.nixlore.dev>
References: <95516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95516/commits/6099fcffab822fd10d93f6b65bff5006b8f8d14c
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docker/default.nix b/pkgs/development/python-modules/docker/default.nix
index fd43e8cf77c4..ca1f4c8e2d66 100644
--- a/pkgs/development/python-modules/docker/default.nix
+++ b/pkgs/development/python-modules/docker/default.nix
@@ -11,11 +11,11 @@
 
 buildPythonPackage rec {
   pname = "docker";
-  version = "4.2.2";
+  version = "4.3.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0m4vgk2831yfdjy8vqyvvfnmwv270a44z358frdzb672wzfbmvi6";
+    sha256 = "14xgsvvjj5g0d3cp0zdfigpgcqjc4zd455izc4qam1dg5j7jc6j3";
   };
 
   nativeBuildInputs = lib.optional isPy27 mock;
