From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.syrupy_5: 5.5.3 -> 7.0.4
Date: Sat, 17 Oct 2026 12:45:59 +0000
Message-ID: <575243.patch.fea1fe784d4c@nixpkgs.nixlore.dev>
In-Reply-To: <575243@nixpkgs.nixlore.dev>
References: <575243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575243/commits/fea1fe784d4c73e6b25af689557b83da002e59e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/syrupy/5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/syrupy/5.nix b/pkgs/development/python-modules/syrupy/5.nix
index 08a2e69b4708..0391487e7389 100644
--- a/pkgs/development/python-modules/syrupy/5.nix
+++ b/pkgs/development/python-modules/syrupy/5.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "syrupy";
-  version = "5.5.3";
+  version = "7.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "syrupy-project";
     repo = "syrupy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aFwYJsDviI7j7xeEdtDGy0t4JCLMr/z57Gjl9mQo0SE=";
+    hash = "sha256-JGMT3YZATFmO+QUg+ZHmRfYAPmTc00ptSLtIWGMA+xU=";
   };
 
   build-system = [ hatchling ];
