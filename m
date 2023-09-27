From: "Stefan Tatschner" <stefan@rumpelsepp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gallia: 1.1.4 -> 1.3.0
Date: Wed, 27 Sep 2023 10:45:59 +0000
Message-ID: <257633.patch.58fdc00f6929@nixpkgs.nixlore.dev>
In-Reply-To: <257633@nixpkgs.nixlore.dev>
References: <257633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257633/commits/58fdc00f69298bfb93ee55664f8cd4994937357a
X-GitHub-Login: rumpelsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gallia/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/gallia/default.nix b/pkgs/tools/security/gallia/default.nix
index f0e71f8c9c05..d8562f6bae1f 100644
--- a/pkgs/tools/security/gallia/default.nix
+++ b/pkgs/tools/security/gallia/default.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "gallia";
-  version = "1.1.4";
+  version = "1.3.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "Fraunhofer-AISEC";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-McHzHK404kDB992T2f84dZHDxujpPIz4qglYMmv3kTw=";
+    hash = "sha256-ofGAeTPEvzFTswDSR2xdlF5qxE41xsNeOB0G4xbHJYo=";
   };
 
   pythonRelaxDeps = [
@@ -34,7 +34,9 @@ python3.pkgs.buildPythonApplication rec {
     argcomplete
     can
     construct
+    exitcode
     msgspec
+    platformdirs
     pydantic
     pygit2
     tabulate
