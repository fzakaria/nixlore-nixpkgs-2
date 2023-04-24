From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.ttp-templates: 0.3.4 -> 0.3.5
Date: Mon, 24 Apr 2023 22:19:24 +0000
Message-ID: <228041.patch.11d5f170ad71@nixpkgs.nixlore.dev>
In-Reply-To: <228041@nixpkgs.nixlore.dev>
References: <228041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228041/commits/11d5f170ad714021b82c62e64666d3eb47d679af
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dmulyalin/ttp_templates/compare/refs/tags/0.3.4...0.3.5

Changelog: https://github.com/dmulyalin/ttp_templates/releases/tag/0.3.5
---
 pkgs/development/python-modules/ttp-templates/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ttp-templates/default.nix b/pkgs/development/python-modules/ttp-templates/default.nix
index 364041704d55..77acc320fe85 100644
--- a/pkgs/development/python-modules/ttp-templates/default.nix
+++ b/pkgs/development/python-modules/ttp-templates/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "ttp-templates";
-  version = "0.3.4";
+  version = "0.3.5";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
