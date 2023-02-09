From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! python310Packages.bokeh: 2.4.3 -> 3.2.0
Date: Thu, 09 Feb 2023 00:01:32 +0000
Message-ID: <215406.patch.cbf2b11d36f4@nixpkgs.nixlore.dev>
In-Reply-To: <215406@nixpkgs.nixlore.dev>
References: <215406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215406/commits/cbf2b11d36f4a8e42c18796561cf1cec0c6f9529
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bokeh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
index 28885dc50f85..9f6b09a6efc9 100644
--- a/pkgs/development/python-modules/bokeh/default.nix
+++ b/pkgs/development/python-modules/bokeh/default.nix
@@ -37,13 +37,13 @@
 
 let
   # update together with panel, which is not straightforward
-  version = "3.2.0";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "bokeh";
     repo = "bokeh";
     rev = "refs/tags/${version}";
-    hash = "sha256-YgmGpMtIeuEHkWg7tx4ItBOQfdsVripXg+Aa3+KdsAA=";
+    hash = "sha256-Z9xmgxnmjC6tKyvhLQm1eIgXaPoMw+UBOW2iWlqkjWY=";
   };
 
   bokehjs = buildNpmPackage {
@@ -53,7 +53,7 @@ let
     inherit src;
     sourceRoot = "source/bokehjs";
 
-    npmDepsHash = "sha256-hUoofSZkFY/h5UoPVldYiQW8OtQ8W786ZUgpmIwTdeI=";
+    npmDepsHash = "sha256-BbSMLlrYzXjmmn4LSQGsMZMRtSdyouoN8aaHGYekgi0=";
 
     preInstall = ''
       # install files that are in the upstream tarball but not covered
