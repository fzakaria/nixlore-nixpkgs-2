From: "Honza Pokorny" <honza@pokorny.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python38Packages.celery: 5.1.2 -> 5.2.0
Date: Tue, 16 Nov 2021 14:24:44 +0000
Message-ID: <146249.patch.d45b0b0f05cd@nixpkgs.nixlore.dev>
In-Reply-To: <146249@nixpkgs.nixlore.dev>
References: <146249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146249/commits/d45b0b0f05cd04f00c4f18b0ae3d44492c2a3992
X-GitHub-Login: honza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index cd6d21b7c651..eda5f0467a34 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "celery";
-  version = "5.1.2";
+  version = "5.2.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "8d9a3de9162965e97f8e8cc584c67aad83b3f7a267584fa47701ed11c3e0d4b0";
+    sha256 = "4d858a8fe53c07a9f0cbf8cf1da28e8abe5464d0aba5713bf83908e74277734b";
   };
 
   # click  is only used for the repl, in most cases this shouldn't impact
