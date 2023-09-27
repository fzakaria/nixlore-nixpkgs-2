From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.dingz: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:39 +0000
Message-ID: <257527.patch.a5045422ab26@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/a5045422ab269acff8dfbbfd11385a0019b4441d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dingz/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dingz/default.nix b/pkgs/development/python-modules/dingz/default.nix
index 6ad22e7f4ced..2cc159157536 100644
--- a/pkgs/development/python-modules/dingz/default.nix
+++ b/pkgs/development/python-modules/dingz/default.nix
@@ -3,6 +3,7 @@
 , async-timeout
 , buildPythonPackage
 , click
+, setuptools
 , fetchFromGitHub
 , pythonOlder
 }:
@@ -25,6 +26,7 @@ buildPythonPackage rec {
     aiohttp
     async-timeout
     click
+    setuptools # needed for 'pkg_resources'
   ];
 
   # Project has no tests
