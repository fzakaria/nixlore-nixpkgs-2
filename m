From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.psycopg: 3.3.8 -> 3.3.10
Date: Sun, 13 Dec 2026 21:53:07 +0000
Message-ID: <602064.patch.99783e46ccb6@nixpkgs.nixlore.dev>
In-Reply-To: <602064@nixpkgs.nixlore.dev>
References: <602064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602064/commits/99783e46ccb6af2988b7d66be625821eeb210c6a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/psycopg/psycopg/compare/3.3.8...3.3.10

Changelog: https://github.com/psycopg/psycopg/blob/3.3.10/docs/news.rst#current-release
---
 pkgs/development/python-modules/psycopg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index 2a942984e2d4..edc7bf9a6998 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -33,14 +33,14 @@
 
 let
   pname = "psycopg";
-  version = "3.3.8";
+  version = "3.3.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "psycopg";
     repo = "psycopg";
     tag = version;
-    hash = "sha256-Y1qSWMNXkvJBOVhRtRXBwHe+Jzyx/NiO1nnUKR0Hygw=";
+    hash = "sha256-Ae03bBCYmbt7jj7yhGmGh11vlwss+q+7nDm1+Jo4VSY=";
   };
 
   patches = [
