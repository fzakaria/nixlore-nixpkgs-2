From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.pyjwt: remove unused types-cryptography input
Date: Mon, 10 Oct 2022 23:36:38 +0000
Message-ID: <195432.patch.920b85b49924@nixpkgs.nixlore.dev>
In-Reply-To: <195432@nixpkgs.nixlore.dev>
References: <195432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195432/commits/920b85b49924bf7a65b9d5d53078f09c8992c93e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyjwt/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyjwt/default.nix b/pkgs/development/python-modules/pyjwt/default.nix
index 54df7457a35c..a46a05ba9c23 100644
--- a/pkgs/development/python-modules/pyjwt/default.nix
+++ b/pkgs/development/python-modules/pyjwt/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , cryptography
-, types-cryptography
 , pytestCheckHook
 , pythonOlder
 , sphinxHook
