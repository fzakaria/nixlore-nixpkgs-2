From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cloup: 4.0.0 -> 4.1.0
Date: Sun, 13 Dec 2026 07:34:44 +0000
Message-ID: <601725.patch.c79e1a945d21@nixpkgs.nixlore.dev>
In-Reply-To: <601725@nixpkgs.nixlore.dev>
References: <601725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601725/commits/c79e1a945d217df3a0816343c7778a8fed79eeeb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213073444.xOqLPvd0d4S41WL1THdsfXzLF8ePX0KGhnAPQYUo38Y@z>

---
 pkgs/development/python-modules/cloup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cloup/default.nix b/pkgs/development/python-modules/cloup/default.nix
index d4c121f70ba9..60fbdde2ea41 100644
--- a/pkgs/development/python-modules/cloup/default.nix
+++ b/pkgs/development/python-modules/cloup/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cloup";
-  version = "4.0.0";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "janluke";
     repo = "cloup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sXJvGVw6TZoZ/tnalRDPyX9WN9GJg6PdiRYYRJYVMOE=";
+    hash = "sha256-dnIIJlI4pbjWhMm54FcOizyzCYNI6sII5hWkJKvQS9I=";
   };
 
   build-system = [
