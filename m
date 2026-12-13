From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ical: 14.3.1 -> 14.4.0
Date: Sun, 13 Dec 2026 23:24:07 +0000
Message-ID: <602116.patch.715fdd0fe378@nixpkgs.nixlore.dev>
In-Reply-To: <602116@nixpkgs.nixlore.dev>
References: <602116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602116/commits/715fdd0fe3784101381b41d9c189ce2ec03e89c6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/ical/compare/14.3.1...14.4.0

Changelog: https://github.com/allenporter/ical/releases/tag/14.4.0
---
 pkgs/development/python-modules/ical/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index 9d32a8c33a98..72d1736f649c 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ical";
-  version = "14.3.1";
+  version = "14.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "ical";
     tag = finalAttrs.version;
-    hash = "sha256-PqFeb+dPKC3BhHHREjME9PRVz6fU4W3EFok90Z8ETWU=";
+    hash = "sha256-AQgQuK+yXiTt8Rxz98dx/S68jQQwNeNBMKuXFj27lEA=";
   };
 
   build-system = [ setuptools ];
