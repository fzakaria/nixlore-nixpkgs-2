From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.hass-nabucasa: 0.71.1 -> 0.73.0
Date: Thu, 28 Sep 2023 22:45:35 +0000
Message-ID: <257925.patch.d7a45e52b699@nixpkgs.nixlore.dev>
In-Reply-To: <257925@nixpkgs.nixlore.dev>
References: <257925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257925/commits/d7a45e52b699a5906cf9f97b7e5e7feaab19f555
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nabucasa/hass-nabucasa/compare/refs/tags/0.71.1...0.73.0

Changelog: https://github.com/NabuCasa/hass-nabucasa/releases/tag/0.73.0
---
 pkgs/development/python-modules/hass-nabucasa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index c33551f8db45..609ac08c327f 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "hass-nabucasa";
-  version = "0.71.1";
+  version = "0.73.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "nabucasa";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-3j4Or6RXPFoFpny4MLSni9qKmrEDmsGKHky/qeGHGiw=";
+    hash = "sha256-idlFCqdvX48EwIzC1rJzkBLCYENOfAYv75x0mBqLmGw=";
   };
 
   postPatch = ''
