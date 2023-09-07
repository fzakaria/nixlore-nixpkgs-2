From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.pyenphase: 1.9.2 -> 1.9.3
Date: Thu, 07 Sep 2023 09:02:28 +0000
Message-ID: <253822.patch.fdc2d674ea0c@nixpkgs.nixlore.dev>
In-Reply-To: <253822@nixpkgs.nixlore.dev>
References: <253822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253822/commits/fdc2d674ea0cabd95a5c9a9f5d04f8fded1b908b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyenphase/pyenphase/compare/refs/tags/v1.9.2...v1.9.3

Changelog: https://github.com/pyenphase/pyenphase/blob/1.9.3/CHANGELOG.md
---
 pkgs/development/python-modules/pyenphase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyenphase/default.nix b/pkgs/development/python-modules/pyenphase/default.nix
index 18299f066e7e..b2513a37ab49 100644
--- a/pkgs/development/python-modules/pyenphase/default.nix
+++ b/pkgs/development/python-modules/pyenphase/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "pyenphase";
-  version = "1.9.2";
+  version = "1.9.3";
   format = "pyproject";
 
   disabled = pythonOlder "3.11";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "pyenphase";
     repo = "pyenphase";
     rev = "refs/tags/v${version}";
-    hash = "sha256-v2RrhPb0LGYr1FSpHDD3m7eldFFEkFk2kfzbqUcVtwU=";
+    hash = "sha256-Wcv5E0Oj8wkVOPGz9viXMNpaqK00xti+pF5Jt6mCWi4=";
   };
 
   postPatch = ''
