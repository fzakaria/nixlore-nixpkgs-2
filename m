From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.ismartgate: 4.0.4 -> 5.0.0
Date: Wed, 20 Sep 2023 21:08:25 +0000
Message-ID: <256374.patch.ce1a78003fe7@nixpkgs.nixlore.dev>
In-Reply-To: <256374@nixpkgs.nixlore.dev>
References: <256374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256374/commits/ce1a78003fe712b107ad4afe6cf26c7d68dca007
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/ismartgate/compare/refs/tags/v4.0.4...v5.0.0

Changelog: https://github.com/bdraco/ismartgate/releases/tag/v5.0.0
---
 pkgs/development/python-modules/ismartgate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ismartgate/default.nix b/pkgs/development/python-modules/ismartgate/default.nix
index fd1d81014c82..c0200c676541 100644
--- a/pkgs/development/python-modules/ismartgate/default.nix
+++ b/pkgs/development/python-modules/ismartgate/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   version = "5.0.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "bdraco";
