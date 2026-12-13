From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.credsweeper: 1.20.1 -> 1.20.2
Date: Sun, 13 Dec 2026 11:35:13 +0000
Message-ID: <601807.patch.a157b433012c@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/a157b433012c571bf040ffccfb5e395f7854ee97
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213113513.cgQRNSYDzwxdFQ1GAJ-y_VsUC_gnc7x5po3qMBDp2h4@z>

Diff: https://github.com/Samsung/CredSweeper/compare/v1.20.1...v1.20.2

Changelog: https://github.com/Samsung/CredSweeper/releases/tag/v1.20.2
---
 pkgs/development/python-modules/credsweeper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
index 26a1524caa67..8b8b4350ae07 100644
--- a/pkgs/development/python-modules/credsweeper/default.nix
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "credsweeper";
-  version = "1.20.1";
+  version = "1.20.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "CredSweeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EgpoeqEvBFZ4DaouancipPuCIVr9+kFvApzGYOMSP1c=";
+    hash = "sha256-T1YCbplO9LlU9HjYVyvGYSrWdEoSOOdz/nx7Go6KhRg=";
   };
 
   build-system = [ hatchling ];
