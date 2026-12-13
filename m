From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.validate-pyproject-schema-store: 2026.12.09 -> 2026.12.12
Date: Sun, 13 Dec 2026 11:35:14 +0000
Message-ID: <601807.patch.f2e541e230d4@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/f2e541e230d403d3c5cddc15a3c8cd9ec256c0da
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213113514.S5jAX51cyqkRZGQV6RTeIH4Jjgh90wFYNCjH_VEKzH8@z>

Diff: https://github.com/henryiii/validate-pyproject-schema-store/compare/2026.12.09...2026.12.12

Changelog: https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/2026.12.12
---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index 3954eb44f04a..517cf45c1c5b 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.12.09";
+  version = "2026.12.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-yYJd24iEj0eo+6cy+XK4ZVtvJ9No1zMf3CG1j4fIWeA=";
+    hash = "sha256-OWTGMhXdAxpDbterEYeSRMTqHT97p+iUUegkMgzeliM=";
   };
 
   build-system = [ hatchling ];
