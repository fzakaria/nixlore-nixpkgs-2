From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fromager: 0.105.0 -> 0.106.0
Date: Sun, 13 Dec 2026 08:18:43 +0000
Message-ID: <601739.patch.22d8ed26e4dd@nixpkgs.nixlore.dev>
In-Reply-To: <601739@nixpkgs.nixlore.dev>
References: <601739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601739/commits/22d8ed26e4dd7eea8964ce63574e5685e822a008
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fromager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/fromager/package.nix b/pkgs/by-name/fr/fromager/package.nix
index 941c3ba9648a..21a0f6111915 100644
--- a/pkgs/by-name/fr/fromager/package.nix
+++ b/pkgs/by-name/fr/fromager/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fromager";
-  version = "0.105.0";
+  version = "0.106.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-wheel-build";
     repo = "fromager";
     tag = finalAttrs.version;
-    hash = "sha256-RTu0wjfO5o1ByjNMK5YllqW9eg/dI62H6GRSEBbZ9tg=";
+    hash = "sha256-XF+gEjW4Ex8U7Unib07xzU8r9MZAV7Gs7BFPcDA1RiU=";
   };
 
   build-system = with python3Packages; [
