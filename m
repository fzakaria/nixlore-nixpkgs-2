From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gocardless-pro: 3.28.0 -> 3.29.1
Date: Sun, 13 Dec 2026 19:23:49 +0000
Message-ID: <601980.patch.5d9ab86f5b9c@nixpkgs.nixlore.dev>
In-Reply-To: <601980@nixpkgs.nixlore.dev>
References: <601980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601980/commits/5d9ab86f5b9c3f6b0ab2759aba0a9c885e8a46d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213192349.KNWSIc3leQ_hdLdoJPmlUPsGxWFyj39RjCW8GZzoYL4@z>

---
 pkgs/development/python-modules/gocardless-pro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gocardless-pro/default.nix b/pkgs/development/python-modules/gocardless-pro/default.nix
index 55095a7767a5..b69da4ab8e2d 100644
--- a/pkgs/development/python-modules/gocardless-pro/default.nix
+++ b/pkgs/development/python-modules/gocardless-pro/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage rec {
   pname = "gocardless-pro";
-  version = "3.28.0";
+  version = "3.29.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gocardless";
     repo = "gocardless-pro-python";
     tag = "v${version}";
-    hash = "sha256-bFOX1mVgxCoJytp+7RnBAmaCnI71uCEOQZZ4M1ihp84=";
+    hash = "sha256-293oP2LlLFDkb1C8KC78AyC9nuUWGnx02MQ7COnChas=";
   };
 
   build-system = [ setuptools ];
