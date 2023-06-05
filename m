From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pymodbus: 3.1.3 -> 3.3.0
Date: Mon, 05 Jun 2023 07:39:24 +0000
Message-ID: <236049.patch.133e9a6b8536@nixpkgs.nixlore.dev>
In-Reply-To: <236049@nixpkgs.nixlore.dev>
References: <236049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236049/commits/133e9a6b8536807551a7b48c8538c4638ec29f86
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymodbus-dev/pymodbus/compare/refs/tags/v3.1.3...v3.3.0

Changelog: https://github.com/pymodbus-dev/pymodbus/releases/tag/v3.3.0
---
 pkgs/development/python-modules/pymodbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymodbus/default.nix b/pkgs/development/python-modules/pymodbus/default.nix
index bc2fa19032f2..db3666fd0d1a 100644
--- a/pkgs/development/python-modules/pymodbus/default.nix
+++ b/pkgs/development/python-modules/pymodbus/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "pymodbus";
-  version = "3.1.3";
+  version = "3.3.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "pymodbus-dev";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-GHyDlt046v4KP9KQRnXH6F+3ikoCjbhVHEQuSdm99a8=";
+    hash = "sha256-ri/QODKawLjaXSiOGIFxKWAuIc2qIG8aIsoXUDOYq2U=";
   };
 
   # Twisted asynchronous version is not supported due to a missing dependency
