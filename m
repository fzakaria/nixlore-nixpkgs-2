From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.globus-sdk: remove six
Date: Thu, 03 Nov 2022 19:16:55 +0000
Message-ID: <199386.patch.ef9f302af911@nixpkgs.nixlore.dev>
In-Reply-To: <199386@nixpkgs.nixlore.dev>
References: <199386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199386/commits/ef9f302af9112e56430c8c7ab22a03a297da7d07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/globus-sdk/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/globus-sdk/default.nix b/pkgs/development/python-modules/globus-sdk/default.nix
index bcf6d91dbbf4..addc372f8a7e 100644
--- a/pkgs/development/python-modules/globus-sdk/default.nix
+++ b/pkgs/development/python-modules/globus-sdk/default.nix
@@ -8,7 +8,6 @@
 , pythonOlder
 , requests
 , responses
-, six
 , typing-extensions
 }:
 
@@ -38,7 +37,6 @@ buildPythonPackage rec {
     mypy
     pytestCheckHook
     responses
-    six
   ];
 
   postPatch = ''
