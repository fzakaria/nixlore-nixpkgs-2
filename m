From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pycomfoconnect: drop unused pytestCheckHook input
Date: Fri, 16 Apr 2021 15:15:45 +0000
Message-ID: <119631.patch.1a11337ccf2b@nixpkgs.nixlore.dev>
In-Reply-To: <119631@nixpkgs.nixlore.dev>
References: <119631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119631/commits/1a11337ccf2b071e166ec2f22a79edeb68494e5c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycomfoconnect/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycomfoconnect/default.nix b/pkgs/development/python-modules/pycomfoconnect/default.nix
index cb40ec8f5273..0c35dc4d5bac 100644
--- a/pkgs/development/python-modules/pycomfoconnect/default.nix
+++ b/pkgs/development/python-modules/pycomfoconnect/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchFromGitHub
 , protobuf
-, pytestCheckHook
 }:
 
 buildPythonPackage rec {
