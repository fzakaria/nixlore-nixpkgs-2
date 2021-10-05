From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] types-{toml, typed-ast}: Add nicoo as maintainer
Date: Tue, 05 Oct 2021 15:22:43 +0000
Message-ID: <140627.patch.0514592b18e5@nixpkgs.nixlore.dev>
In-Reply-To: <140627@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627/commits/0514592b18e55c4ed32462be6531cef7a4510ffa
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At superherointj's invitation:
	https://github.com/NixOS/nixpkgs/pull/140627#issuecomment-936961233
---
 pkgs/development/python-modules/types-toml/default.nix      | 2 +-
 pkgs/development/python-modules/types-typed-ast/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-toml/default.nix b/pkgs/development/python-modules/types-toml/default.nix
index dafbb77e259c..27532577d263 100644
--- a/pkgs/development/python-modules/types-toml/default.nix
+++ b/pkgs/development/python-modules/types-toml/default.nix
@@ -18,6 +18,6 @@ buildPythonPackage rec {
     description = "Typing stubs for toml";
     homepage = "https://github.com/python/typeshed/tree/master/stubs/toml";
     license = licenses.asl20;
-    maintainers = with maintainers; [ superherointj veehaitch ];
+    maintainers = with maintainers; [ nicoo superherointj veehaitch ];
   };
 }
diff --git a/pkgs/development/python-modules/types-typed-ast/default.nix b/pkgs/development/python-modules/types-typed-ast/default.nix
index 2ba006b578c4..34bf51397ab1 100644
--- a/pkgs/development/python-modules/types-typed-ast/default.nix
+++ b/pkgs/development/python-modules/types-typed-ast/default.nix
@@ -21,6 +21,6 @@ buildPythonPackage rec {
     description = "Typing stubs for typed-ast";
     homepage = "https://github.com/python/typeshed";
     license = licenses.asl20;
-    maintainers = with maintainers; [ superherointj veehaitch ];
+    maintainers = with maintainers; [ nicoo superherointj veehaitch ];
   };
 }
