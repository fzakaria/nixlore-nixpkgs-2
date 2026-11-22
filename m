From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.simple-salesforce: 1.12.10 -> 1.12.12
Date: Sun, 22 Nov 2026 18:02:49 +0000
Message-ID: <591799.patch.deda0e9a2d5a@nixpkgs.nixlore.dev>
In-Reply-To: <591799@nixpkgs.nixlore.dev>
References: <591799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591799/commits/deda0e9a2d5a06f8857f3da8385fdde576efbd2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simple-salesforce/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simple-salesforce/default.nix b/pkgs/development/python-modules/simple-salesforce/default.nix
index ab5779b946fa..d2d8c22710c5 100644
--- a/pkgs/development/python-modules/simple-salesforce/default.nix
+++ b/pkgs/development/python-modules/simple-salesforce/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "simple-salesforce";
-  version = "1.12.10";
+  version = "1.12.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simple-salesforce";
     repo = "simple-salesforce";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6Aj4ha1OtYEr7CxXWvSjYDU88tNZE6Fz5oRYyVpWVPI=";
+    hash = "sha256-UMLwy+gGVJOPN7DPqSb3wM+tIa9SlVWwuHkIoDIL1pQ=";
   };
 
   nativeBuildInputs = [ setuptools ];
