From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastdownload: 0.0.8 -> 0.0.9
Date: Mon, 14 Dec 2026 00:31:24 +0000
Message-ID: <602134.patch.b3e40ecbc7fa@nixpkgs.nixlore.dev>
In-Reply-To: <602134@nixpkgs.nixlore.dev>
References: <602134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602134/commits/b3e40ecbc7fa303e5657a82cebf3b11217850c2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastdownload/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastdownload/default.nix b/pkgs/development/python-modules/fastdownload/default.nix
index 80bce068c88d..4f63af47a6bc 100644
--- a/pkgs/development/python-modules/fastdownload/default.nix
+++ b/pkgs/development/python-modules/fastdownload/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastdownload";
-  version = "0.0.8";
+  version = "0.0.9";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-euYXbi45feiiV2TUvhswTJu+gV582f82hW98uph0s/c=";
+    hash = "sha256-ittILnydP5YHemLqowiRcFLun+8BlnOShqUFxazcqTg=";
   };
 
   build-system = [ setuptools ];
