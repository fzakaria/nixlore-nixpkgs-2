From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python314Packages.contexttimer: fix version date
Date: Fri, 07 Aug 2026 01:26:56 +0000
Message-ID: <550063.patch.b1a8773e8180@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/b1a8773e81807ad823d8219c42eff88a1ec06adc
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/brouberol/contexttimer/commit/8e77927b8b75365f8e2bc456d2457b3e47c67815 was made at 2024-08-05
---
 pkgs/development/python-modules/contexttimer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/contexttimer/default.nix b/pkgs/development/python-modules/contexttimer/default.nix
index 637d6426be15..88d2111d3789 100644
--- a/pkgs/development/python-modules/contexttimer/default.nix
+++ b/pkgs/development/python-modules/contexttimer/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "contexttimer";
-  version = "0.3.3-unstable-2024-09-05";
+  version = "0.3.3-unstable-2024-08-05";
   pyproject = true;
 
   src = fetchFromGitHub {
