From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.tololib: 0.1.0b3 -> 0.1.0b4
Date: Sat, 14 Jan 2023 14:13:47 +0000
Message-ID: <210707.patch.9abce2dd4f79@nixpkgs.nixlore.dev>
In-Reply-To: <210707@nixpkgs.nixlore.dev>
References: <210707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210707/commits/9abce2dd4f79db7dfaf3abd30b7d107cb72c74ae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/MatthiasLohr/tololib/-/compare/v0.1.0b3...v0.1.0b4

Changelog: https://gitlab.com/MatthiasLohr/tololib/-/blob/v0.1.0b4/CHANGELOG.md
---
 pkgs/development/python-modules/tololib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tololib/default.nix b/pkgs/development/python-modules/tololib/default.nix
index e682460ac226..d4ca96c82d08 100644
--- a/pkgs/development/python-modules/tololib/default.nix
+++ b/pkgs/development/python-modules/tololib/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "tololib";
-  version = "0.1.0b3";
+  version = "0.1.0b4";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "MatthiasLohr";
     repo = pname;
     rev = "v${version}";
-    sha256 = "qkdMy6/ZuBksbBTbDhPyCPWMjubQODjdMsqHTJ7QvQI=";
+    hash = "sha256-2OQaJR70bx8qWs1IPErF+B3X1iRvHW74axTqtdvum3U=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
