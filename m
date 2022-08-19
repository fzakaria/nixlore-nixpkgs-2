From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmk: remove linters
Date: Fri, 19 Aug 2022 19:10:35 +0000
Message-ID: <187486.patch.a261ff309b5f@nixpkgs.nixlore.dev>
In-Reply-To: <187486@nixpkgs.nixlore.dev>
References: <187486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187486/commits/a261ff309b5f8d2fd9cb99cf5c14a0eaebdb582f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qmk/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
index 510e1e457744..e7c02c6942d0 100644
--- a/pkgs/tools/misc/qmk/default.nix
+++ b/pkgs/tools/misc/qmk/default.nix
@@ -18,9 +18,7 @@ python3.pkgs.buildPythonApplication rec {
   };
 
   nativeBuildInputs = with python3.pkgs; [
-    flake8
     nose2
-    pep8-naming
     setuptools-scm
     yapf
   ];
