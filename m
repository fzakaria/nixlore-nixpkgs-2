From: "Kai Borowiak" <quartoxuna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Update pkgs/development/python-modules/restinstance/default.nix
Date: Fri, 01 Sep 2023 09:00:31 +0000
Message-ID: <252734.patch.871ac59c2c32@nixpkgs.nixlore.dev>
In-Reply-To: <252734@nixpkgs.nixlore.dev>
References: <252734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252734/commits/871ac59c2c32616cf85880189e028f18246cdc48
X-GitHub-Login: quartoxuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

style: linting

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/restinstance/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/restinstance/default.nix b/pkgs/development/python-modules/restinstance/default.nix
index 8f04bf66afb55..633ae1031efdd 100644
--- a/pkgs/development/python-modules/restinstance/default.nix
+++ b/pkgs/development/python-modules/restinstance/default.nix
@@ -1,4 +1,9 @@
-{ lib, fetchFromGitHub, buildPythonPackage, jsonschema, nox }:
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, jsonschema
+, nox
+}:
 
 buildPythonPackage rec {
   pname = "RESTinstance";
