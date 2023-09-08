From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.dataclass-factory: 2.13 -> 2.16
Date: Fri, 08 Sep 2023 13:29:57 +0000
Message-ID: <254037.patch.7b11f011022b@nixpkgs.nixlore.dev>
In-Reply-To: <254037@nixpkgs.nixlore.dev>
References: <254037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254037/commits/7b11f011022b2ec01207c9cf5e989489306fe46f
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/reagento/dataclass-factory/compare/2.13...2.16

Changelog: https://github.com/reagento/dataclass-factory/releases/tag/2.16
---
 pkgs/development/python-modules/dataclass-factory/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dataclass-factory/default.nix b/pkgs/development/python-modules/dataclass-factory/default.nix
index 28caa864d456..b6ce77a51f00 100644
--- a/pkgs/development/python-modules/dataclass-factory/default.nix
+++ b/pkgs/development/python-modules/dataclass-factory/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "dataclass-factory";
-  version = "2.13";
+  version = "2.16";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "reagento";
     repo = "dataclass-factory";
     rev = version;
-    hash = "sha256-hNPuqs3TvDleIxflCW5rutbXjDotFRLCNJlcTBFxFAw=";
+    hash = "sha256-0BIWgyAV1hJzFX4xYFqswvQi5F1Ce+V9FKSmNYuJfZM=";
   };
 
   nativeCheckInputs = [
