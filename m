From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python39Packages.zstandard: add pythonImportsCheck
Date: Wed, 23 Mar 2022 09:13:45 +0000
Message-ID: <165417.patch.d1fe50a4ac1a@nixpkgs.nixlore.dev>
In-Reply-To: <165417@nixpkgs.nixlore.dev>
References: <165417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165417/commits/d1fe50a4ac1a4048a39d1e557b4ecdeefd09c3f5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zstandard/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/zstandard/default.nix b/pkgs/development/python-modules/zstandard/default.nix
index 856ca0ee0249..e7db418f8f27 100755
--- a/pkgs/development/python-modules/zstandard/default.nix
+++ b/pkgs/development/python-modules/zstandard/default.nix
@@ -20,6 +20,8 @@ buildPythonPackage rec {
 
   checkInputs = [ hypothesis ];
 
+  pythonImportsCheck = [ "zstandard" ];
+
   meta = with lib; {
     description = "zstandard bindings for Python";
     homepage = "https://github.com/indygreg/python-zstandard";
