From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python310Packages.transaction: add pythonImportsCheck
Date: Sun, 12 Mar 2023 01:55:27 +0000
Message-ID: <220759.patch.dc206cd60d97@nixpkgs.nixlore.dev>
In-Reply-To: <220759@nixpkgs.nixlore.dev>
References: <220759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220759/commits/dc206cd60d972610bfcb23f573fca7e777f992c9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/transaction/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/transaction/default.nix b/pkgs/development/python-modules/transaction/default.nix
index e7f54db84e56..12a86a134457 100644
--- a/pkgs/development/python-modules/transaction/default.nix
+++ b/pkgs/development/python-modules/transaction/default.nix
@@ -23,6 +23,10 @@ buildPythonPackage rec {
     mock
   ];
 
+  pythonImportsCheck = [
+    "transaction"
+  ];
+
   meta = with lib; {
     description = "Transaction management";
     homepage = "https://transaction.readthedocs.io/";
