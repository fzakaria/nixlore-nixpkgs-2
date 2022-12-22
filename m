From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] python310Packages.quantiphy-eval: fix typo
Date: Thu, 22 Dec 2022 01:06:20 +0000
Message-ID: <207188.patch.1b0bcfbef131@nixpkgs.nixlore.dev>
In-Reply-To: <207188@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188/commits/1b0bcfbef131a4a589d546dc28a5c7e0ce70b23e
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quantiphy-eval/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/quantiphy-eval/default.nix b/pkgs/development/python-modules/quantiphy-eval/default.nix
index e86f9ebb5e95..68eba2e94627 100644
--- a/pkgs/development/python-modules/quantiphy-eval/default.nix
+++ b/pkgs/development/python-modules/quantiphy-eval/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   # tests require quantiphy import
   doCheck = false;
 
-  # Also affeted by the circular dependency on quantiphy
+  # Also affected by the circular dependency on quantiphy
   # pythonImportsCheck = [
   #   "quantiphy_eval"
   # ];
