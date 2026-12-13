From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-cachalot: pass pytest -o options as single arguments
Date: Sun, 13 Dec 2026 06:11:42 +0000
Message-ID: <601710.patch.3bdfc683a074@nixpkgs.nixlore.dev>
In-Reply-To: <601710@nixpkgs.nixlore.dev>
References: <601710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601710/commits/3bdfc683a0741f9517ab945103fa99990222f5a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bbb453b2a70163fe77cac8a4b9d01bf5538e2446)
---
 pkgs/development/python-modules/django-cachalot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-cachalot/default.nix b/pkgs/development/python-modules/django-cachalot/default.nix
index 80c077a3ef13..a4dfd1319292 100644
--- a/pkgs/development/python-modules/django-cachalot/default.nix
+++ b/pkgs/development/python-modules/django-cachalot/default.nix
@@ -61,8 +61,8 @@ buildPythonPackage rec {
   '';
 
   pytestFlags = [
-    "-o python_files=*.py"
-    "-o collect_imported_tests=false"
+    "-opython_files=*.py"
+    "-ocollect_imported_tests=false"
     "cachalot/tests"
     "cachalot/admin_tests"
   ];
