From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tatsu: Remove myself as maintainer
Date: Sun, 17 Jul 2022 13:30:13 +0000
Message-ID: <181850.patch.f90821b26592@nixpkgs.nixlore.dev>
In-Reply-To: <181850@nixpkgs.nixlore.dev>
References: <181850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181850/commits/f90821b265923a5464d15188976fd7b565ce7f16
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only ever maintained this package for ics but I don't maintain/use ics
anymore (9ce8939ba59).
---
 pkgs/development/python-modules/tatsu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tatsu/default.nix b/pkgs/development/python-modules/tatsu/default.nix
index a78952b1e493..2bbd7dd532f9 100644
--- a/pkgs/development/python-modules/tatsu/default.nix
+++ b/pkgs/development/python-modules/tatsu/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     '';
     homepage = "https://tatsu.readthedocs.io/";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [ ];
   };
 
 }
