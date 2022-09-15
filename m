From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pdm-pep517: add missing setuptools test dependency
Date: Thu, 15 Sep 2022 12:22:23 +0000
Message-ID: <191327.patch.123891e75845@nixpkgs.nixlore.dev>
In-Reply-To: <191327@nixpkgs.nixlore.dev>
References: <191327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191327/commits/123891e75845d13dd11fe926b27ac024054b6243
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the dependency was present as it was added by buildPythonPackage.
---
 pkgs/development/python-modules/pdm-pep517/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pdm-pep517/default.nix b/pkgs/development/python-modules/pdm-pep517/default.nix
index 4d16bcca780f..156226536bcf 100644
--- a/pkgs/development/python-modules/pdm-pep517/default.nix
+++ b/pkgs/development/python-modules/pdm-pep517/default.nix
@@ -29,6 +29,7 @@ buildPythonPackage rec {
     setuptools
     pytestCheckHook
     git
+    setuptools
   ];
 
   meta = with lib; {
