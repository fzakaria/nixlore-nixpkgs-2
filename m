From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eliot: 1.18.1 -> 1.19.0
Date: Sun, 13 Dec 2026 07:38:58 +0000
Message-ID: <601726.patch.64fc48335a27@nixpkgs.nixlore.dev>
In-Reply-To: <601726@nixpkgs.nixlore.dev>
References: <601726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601726/commits/64fc48335a2796a42648ff966c646bb7b645ce0b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/itamarst/eliot/compare/1.18.1...1.19.0

Changelog: https://github.com/itamarst/eliot/blob/1.19.0/docs/source/news.rst
---
 pkgs/development/python-modules/eliot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eliot/default.nix b/pkgs/development/python-modules/eliot/default.nix
index b485190af8e3..bfe8a543d3ab 100644
--- a/pkgs/development/python-modules/eliot/default.nix
+++ b/pkgs/development/python-modules/eliot/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "eliot";
-  version = "1.18.1";
+  version = "1.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "itamarst";
     repo = "eliot";
     tag = finalAttrs.version;
-    hash = "sha256-szp/ACR9F9pENOGdwPtuOkGrws5PyFMMBkcKho78kyU=";
+    hash = "sha256-S7yjfyBE9eRmUT410PYSfKlrJtCaaFpOX+PPp1JjtyU=";
   };
 
   build-system = [
