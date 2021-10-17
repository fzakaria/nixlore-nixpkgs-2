From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] python3Packages.httpx-socks: 0.5.0 -> 0.5.1
Date: Sun, 17 Oct 2021 11:01:05 +0000
Message-ID: <141974.patch.910853380fda@nixpkgs.nixlore.dev>
In-Reply-To: <141974@nixpkgs.nixlore.dev>
References: <141974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141974/commits/910853380fda3f7f5805ea27abe2a503e21e75a6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpx-socks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httpx-socks/default.nix b/pkgs/development/python-modules/httpx-socks/default.nix
index c8f9bb6eb8c8..76b4cc40af66 100644
--- a/pkgs/development/python-modules/httpx-socks/default.nix
+++ b/pkgs/development/python-modules/httpx-socks/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "httpx-socks";
-  version = "0.5.0";
+  version = "0.5.1";
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "romis2012";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-JIzyF9opNfzdW5p6RE3W3iMqt5KL1A9k3lg5+mInPU8=";
+    sha256 = "sha256-Cwazage26FkFOf0NObwhdfb35scT3SaX3UJFaoH733g=";
   };
 
   propagatedBuildInputs = [
