From: "Davide Dapelo" <dav.dap83@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tensorboard: new version
Date: Wed, 12 Jul 2023 12:25:04 +0000
Message-ID: <243066.patch.45d6f6aa295e@nixpkgs.nixlore.dev>
In-Reply-To: <243066@nixpkgs.nixlore.dev>
References: <243066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243066/commits/45d6f6aa295ee7c9cfd3ba4d6a95cb999c6774fa
X-GitHub-Login: davidedapelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorboard/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tensorboard/default.nix b/pkgs/development/python-modules/tensorboard/default.nix
index 7a10279ce88f..3a9acca107f9 100644
--- a/pkgs/development/python-modules/tensorboard/default.nix
+++ b/pkgs/development/python-modules/tensorboard/default.nix
@@ -24,15 +24,14 @@
 
 buildPythonPackage rec {
   pname = "tensorboard";
-  version = "2.11.0";
+  version = "2.13.0";
   format = "wheel";
-  disabled = pythonOlder "3.6" || pythonAtLeast "3.11";
 
   src = fetchPypi {
     inherit pname version format;
     dist = "py3";
     python = "py3";
-    hash = "sha256-oOWS7oeWLhevPw3Of6rj+70jkDAVnp5iXM6BC341xT0=";
+    hash = "sha256-q2mWHr3b3cg/X6L/kjNXK9rVuIN3jDXk/pS/F5i9hIE=";
   };
 
   nativeBuildInputs = [
