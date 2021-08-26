From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/pandas/default.nix
Date: Thu, 26 Aug 2021 16:27:55 +0000
Message-ID: <135814.patch.23f7c84dbc81@nixpkgs.nixlore.dev>
In-Reply-To: <135814@nixpkgs.nixlore.dev>
References: <135814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135814/commits/23f7c84dbc817db2c02724e8a9786c7857641bba
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 pkgs/development/python-modules/pandas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index d5f9cd19ac79..6c99a0e4f9d6 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -105,7 +105,7 @@ buildPythonPackage rec {
     "test_missing_required_dependency"
     # AssertionError with 1.2.3
     "test_from_coo"
-    # AssertionError with 1.2.4
+    # AssertionError: No common DType exists for the given inputs
     "test_comparison_invalid"
   ] ++ lib.optionals stdenv.isDarwin [
     "test_locale"
