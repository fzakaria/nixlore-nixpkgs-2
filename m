From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnx-ir: 1.1.0 -> 1.2.0
Date: Sun, 13 Dec 2026 21:07:16 +0000
Message-ID: <602039.patch.6047260eb6c5@nixpkgs.nixlore.dev>
In-Reply-To: <602039@nixpkgs.nixlore.dev>
References: <602039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602039/commits/6047260eb6c522aeaa95d6d746bd4fa6fead0f6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnx-ir/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onnx-ir/default.nix b/pkgs/development/python-modules/onnx-ir/default.nix
index 70e5b10356ff..b3b0bd912559 100644
--- a/pkgs/development/python-modules/onnx-ir/default.nix
+++ b/pkgs/development/python-modules/onnx-ir/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "onnx-ir";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "onnx";
     repo = "ir-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nsObjSOql27xzyyXupL7SCa6fjUQuPjGbBzKJRO+nTQ=";
+    hash = "sha256-XSaSqfMCXJXP2EG8CgESH34WTCQxz2rJgTgffTE+hhY=";
   };
 
   build-system = [
