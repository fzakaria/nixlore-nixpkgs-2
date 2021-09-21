From: "Andrea Scarpino" <andrea@scarpino.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Update pkgs/development/python-modules/molecule/default.nix
Date: Tue, 21 Sep 2021 22:41:43 +0000
Message-ID: <138849.patch.07a666040bf0@nixpkgs.nixlore.dev>
In-Reply-To: <138849@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849/commits/07a666040bf028f63a7762137f2fb55d8116aa13
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/molecule/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
index a49ad17e1d97..79ffec1d1bdf 100644
--- a/pkgs/development/python-modules/molecule/default.nix
+++ b/pkgs/development/python-modules/molecule/default.nix
@@ -25,7 +25,6 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    # loosen dependency constraints
     substituteInPlace setup.cfg \
       --replace 'subprocess-tee >= 0.3.5' 'subprocess-tee' \
       --replace 'cerberus >= 1.3.1, !=1.3.3, !=1.3.4' 'cerberus'
