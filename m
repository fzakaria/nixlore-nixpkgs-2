From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Dear ofborg, please provide me with a propre log
Date: Fri, 15 Apr 2022 19:31:38 +0000
Message-ID: <168817.patch.2c781815e680@nixpkgs.nixlore.dev>
In-Reply-To: <168817@nixpkgs.nixlore.dev>
References: <168817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168817/commits/2c781815e680a9c3a922998e29baa459ee8c2de5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/requests/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
index 0e823536f541..16b521258af2 100644
--- a/pkgs/development/python-modules/requests/default.nix
+++ b/pkgs/development/python-modules/requests/default.nix
@@ -49,6 +49,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pytestFlagsArray = [
+    "-vvv"
+  ];
+
   # AttributeError: 'KeywordMapping' object has no attribute 'get'
   doCheck = !isPy27;
 
