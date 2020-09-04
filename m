From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.pkgs.catalogue: Remove dubplicate argument pytestCheckHook
Date: Fri, 04 Sep 2020 04:24:32 +0000
Message-ID: <97076.patch.8527af3716c2@nixpkgs.nixlore.dev>
In-Reply-To: <97076@nixpkgs.nixlore.dev>
References: <97076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97076/commits/8527af3716c294af50926aebfb9154f9a73b04e1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes staging evaluation.
---
 pkgs/development/python-modules/catalogue/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/catalogue/default.nix b/pkgs/development/python-modules/catalogue/default.nix
index 99c3bcfd70be..1624cbcf36ce 100644
--- a/pkgs/development/python-modules/catalogue/default.nix
+++ b/pkgs/development/python-modules/catalogue/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , pythonOlder
-, pytestCheckHook
 , importlib-metadata
 , pytestCheckHook
 }:
