From: "David Nadlinger" <code@klickverbot.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.isodate: 0.6.0 -> 0.6.1
Date: Wed, 22 Dec 2021 02:41:54 +0000
Message-ID: <151670.patch.175a37af73eb@nixpkgs.nixlore.dev>
In-Reply-To: <151670@nixpkgs.nixlore.dev>
References: <151670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151670/commits/175a37af73eb8d66af130cb9f2827ac47a0a5156
X-GitHub-Login: dnadlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes building for Python 3.10.

GitHub: Fixes #151664.
---
 pkgs/development/python-modules/isodate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/isodate/default.nix b/pkgs/development/python-modules/isodate/default.nix
index 19a643d216ac..21bcc3ed90a3 100644
--- a/pkgs/development/python-modules/isodate/default.nix
+++ b/pkgs/development/python-modules/isodate/default.nix
@@ -7,11 +7,11 @@
 
 buildPythonPackage rec {
   pname = "isodate";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2e364a3d5759479cdb2d37cce6b9376ea504db2ff90252a2e5b7cc89cc9ff2d8";
+    sha256 = "SMWIHefosKDWSMsCTIBi3ITnuEDtgehkx2FP08Envek=";
   };
 
   propagatedBuildInputs = [ six ];
