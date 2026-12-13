From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.iamdata: 0.1.202612111 -> 0.1.202612121
Date: Sun, 13 Dec 2026 11:35:11 +0000
Message-ID: <601807.patch.0fc953fa2b45@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/0fc953fa2b45b814a56bdc4004d05942bc0b7fde
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213113511.e18prJPNHc6ZwW2pMBHEMn1VJ5h8KRmp-26ttnE1QH8@z>

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202612111...v0.1.202612121

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202612121
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index b68c0cd16100..4dbf8b1be56a 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202612111";
+  version = "0.1.202612121";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kAhUjAAL2nbfGHAHH2GlDKP3yuGz3b/rl3RdA072RQs=";
+    hash = "sha256-69UewdRrp4jVtFAnKw3Qk9Y1I7I9zts1fcUdIRcGMtc=";
   };
 
   __darwinAllowLocalNetworking = true;
