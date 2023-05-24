From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.websocket-client: 1.5.2 -> 1.5.3
Date: Wed, 24 May 2023 10:14:40 +0000
Message-ID: <233789.patch.77589a1833b2@nixpkgs.nixlore.dev>
In-Reply-To: <233789@nixpkgs.nixlore.dev>
References: <233789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233789/commits/77589a1833b2b6b3336ab4374a6dcdea38fcbe72
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/websocket-client/websocket-client/blob/v1.5.3/ChangeLog
---
 pkgs/development/python-modules/websocket-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/websocket-client/default.nix b/pkgs/development/python-modules/websocket-client/default.nix
index 14936984f245..611489c96a1a 100644
--- a/pkgs/development/python-modules/websocket-client/default.nix
+++ b/pkgs/development/python-modules/websocket-client/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "websocket-client";
-  version = "1.5.2";
+  version = "1.5.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-x9Z8E7koZF8lnZuEerW1f9LRJyE8pB69iA3h9VO3wjs=";
+    hash = "sha256-uW87zj5U40huvmUEvCK9TBQDkr0utxdk2ym+jyY5qmU=";
   };
 
   propagatedBuildInputs = [
