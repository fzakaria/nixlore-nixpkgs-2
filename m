From: "Dan Callaghan" <djc@djc.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.freetype-py: add danc86 to maintainers, remove goertzenator
Date: Sun, 07 May 2023 10:48:59 +0000
Message-ID: <230494.patch.ed3bef5cc83c@nixpkgs.nixlore.dev>
In-Reply-To: <230494@nixpkgs.nixlore.dev>
References: <230494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230494/commits/ed3bef5cc83cdd9ebd25f829ef25ab9e237b7794
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested by goertzenator on PR #230494.
---
 pkgs/development/python-modules/freetype-py/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/freetype-py/default.nix b/pkgs/development/python-modules/freetype-py/default.nix
index 9e621f4fc4bf..ed62b5170b32 100644
--- a/pkgs/development/python-modules/freetype-py/default.nix
+++ b/pkgs/development/python-modules/freetype-py/default.nix
@@ -43,6 +43,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/rougier/freetype-py";
     description = "FreeType (high-level Python API)";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ goertzenator ];
+    maintainers = with maintainers; [ danc86 ];
   };
 }
