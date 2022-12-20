From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.proxmoxer: 2.0.0 -> 2.0.1
Date: Tue, 20 Dec 2022 15:44:35 +0000
Message-ID: <207017.patch.bcf4bb42502a@nixpkgs.nixlore.dev>
In-Reply-To: <207017@nixpkgs.nixlore.dev>
References: <207017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207017/commits/bcf4bb42502ab1d5531964f8b2caf61c57526b83
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/proxmoxer/proxmoxer/compare/refs/tags/2.0.0...2.0.1

Changelog: https://github.com/proxmoxer/proxmoxer/releases/tag/2.0.1
---
 pkgs/development/python-modules/proxmoxer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/proxmoxer/default.nix b/pkgs/development/python-modules/proxmoxer/default.nix
index c2c47964a00e..4246cc0fed45 100644
--- a/pkgs/development/python-modules/proxmoxer/default.nix
+++ b/pkgs/development/python-modules/proxmoxer/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "proxmoxer";
-  version = "2.0.0";
+  version = "2.0.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = pname;
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-phCeJkiY8XxaD4VQCxOzoInkwWQzHU7ZGdHvxNVgifU=";
+    hash = "sha256-kwD6yJhVTaVAAUVA6k4r6HZy4w+MPDF7DfJBS8wGE/c=";
   };
 
   propagatedBuildInputs = [
