From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fritzconnection: 1.5.0 -> 1.6.0
Date: Sun, 25 Jul 2021 15:36:45 +0000
Message-ID: <131488.patch.5075e22e7d68@nixpkgs.nixlore.dev>
In-Reply-To: <131488@nixpkgs.nixlore.dev>
References: <131488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131488/commits/5075e22e7d68c35445a4ef5c2af1d3475ce1e44e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://fritzconnection.readthedocs.io/en/1.6.0/sources/changes.html
---
 pkgs/development/python-modules/fritzconnection/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fritzconnection/default.nix b/pkgs/development/python-modules/fritzconnection/default.nix
index ad157fbda4c0..c1dceacbc53a 100644
--- a/pkgs/development/python-modules/fritzconnection/default.nix
+++ b/pkgs/development/python-modules/fritzconnection/default.nix
@@ -2,14 +2,14 @@
 
 buildPythonPackage rec {
   pname = "fritzconnection";
-  version = "1.5.0";
+  version = "1.6.0";
 
   # no tests on PyPI
   src = fetchFromGitHub {
     owner = "kbr";
     repo = pname;
     rev = version;
-    sha256 = "sha256-Iw7R+39rpoCTrRD74kBihF7AMcJWxy2xdPhKLznWdlo=";
+    sha256 = "sha256-7Naz/qbDlVpwXYAMENS/txcgCt3oI1QjHaFJQ7HZS5s=";
   };
 
   disabled = pythonOlder "3.6";
