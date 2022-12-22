From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.xattr: fix alignment
Date: Thu, 22 Dec 2022 14:05:22 +0000
Message-ID: <207255.patch.63f882cfd3c9@nixpkgs.nixlore.dev>
In-Reply-To: <207255@nixpkgs.nixlore.dev>
References: <207255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207255/commits/63f882cfd3c9104dd027b5907156c9ada9c87ab8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xattr/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xattr/default.nix b/pkgs/development/python-modules/xattr/default.nix
index 96c4b014f87e..fa9620d9dab3 100644
--- a/pkgs/development/python-modules/xattr/default.nix
+++ b/pkgs/development/python-modules/xattr/default.nix
@@ -9,7 +9,7 @@
 buildPythonPackage rec {
   pname = "xattr";
   version = "0.10.1";
- format = "setuptools";
+  format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
@@ -38,5 +38,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/xattr/xattr";
     changelog = "https://github.com/xattr/xattr/blob/v${version}/CHANGES.txt";
     license = licenses.mit;
+    maintainers = with maintainers; [ ];
   };
 }
