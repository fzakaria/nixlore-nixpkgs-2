From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Thu, 21 Apr 2022 17:50:10 +0000
Message-ID: <169611.patch.b6aeb25bec1d@nixpkgs.nixlore.dev>
In-Reply-To: <169611@nixpkgs.nixlore.dev>
References: <169611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169611/commits/b6aeb25bec1dedf51deee4a6be5ab3b72e1bef3e
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tpm2-pytss/default.nix | 1 -
 pkgs/top-level/python-packages.nix                     | 4 +---
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
index 732648c9ee4a..ba7ae9f0b6b8 100644
--- a/pkgs/development/python-modules/tpm2-pytss/default.nix
+++ b/pkgs/development/python-modules/tpm2-pytss/default.nix
@@ -6,7 +6,6 @@
 
 buildPythonPackage rec {
   pname = "tpm2-pytss";
-
   version = "1.1.0";
   disabled = pythonOlder "3.5";
   format = "pyproject";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a5c4ce6297f6..0dde52a978d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10218,9 +10218,7 @@ in {
 
   tox = callPackage ../development/python-modules/tox { };
 
-  tpm2-pytss = callPackage ../development/python-modules/tpm2-pytss {
-    inherit asn1crypto pkgconfig;
-  };
+  tpm2-pytss = callPackage ../development/python-modules/tpm2-pytss { };
 
   tqdm = callPackage ../development/python-modules/tqdm { };
 
