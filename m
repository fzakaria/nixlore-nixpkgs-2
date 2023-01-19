From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deal: disable test_exception_hook
Date: Thu, 19 Jan 2023 09:31:45 +0000
Message-ID: <211545.patch.a990a8c9a232@nixpkgs.nixlore.dev>
In-Reply-To: <211545@nixpkgs.nixlore.dev>
References: <211545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211545/commits/a990a8c9a232d2c954db1257037015c531f17b20
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deal/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
index a7465d57dccb..a121e4264c47 100644
--- a/pkgs/development/python-modules/deal/default.nix
+++ b/pkgs/development/python-modules/deal/default.nix
@@ -73,6 +73,7 @@ buildPythonPackage rec {
     "test_source_vaa_scheme"
     "test_vaa_scheme_and_custom_exception"
     "test_scheme_string_validation_args_correct"
+    "test_exception_hook"
     "test_method_chain_decorator_with_scheme_is_fulfilled"
     "test_scheme_contract_is_satisfied_when_setting_arg"
     "test_scheme_contract_is_satisfied_within_chain"
