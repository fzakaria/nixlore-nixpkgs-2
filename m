From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.psygnal: 0.6.0 -> 0.8.1
Date: Sat, 25 Feb 2023 16:21:55 +0000
Message-ID: <218279.patch.9a4ce5b84022@nixpkgs.nixlore.dev>
In-Reply-To: <218279@nixpkgs.nixlore.dev>
References: <218279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218279/commits/9a4ce5b840228d4af99452b58d6f928b94dca87b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pyapp-kit/psygnal/blob/v0.8.1/CHANGELOG.md
---
 pkgs/development/python-modules/psygnal/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/psygnal/default.nix b/pkgs/development/python-modules/psygnal/default.nix
index 7893ceade285..83e08324a737 100644
--- a/pkgs/development/python-modules/psygnal/default.nix
+++ b/pkgs/development/python-modules/psygnal/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , hatch-vcs
 , hatchling
+, mypy-extensions
 , numpy
 , pydantic
 , pytest-mypy-plugins
@@ -34,6 +35,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    mypy-extensions
     typing-extensions
   ];
 
