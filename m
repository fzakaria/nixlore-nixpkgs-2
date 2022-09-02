From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.ptpython: add meta.homepage, remove redundand meta.platforms
Date: Fri, 02 Sep 2022 13:17:41 +0000
Message-ID: <189459.patch.a08f2e2fe63b@nixpkgs.nixlore.dev>
In-Reply-To: <189459@nixpkgs.nixlore.dev>
References: <189459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189459/commits/a08f2e2fe63be0fe796f8fd0b3a2a27960f9a814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ptpython/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ptpython/default.nix b/pkgs/development/python-modules/ptpython/default.nix
index cfe65a24ece3..458cd14f7128 100644
--- a/pkgs/development/python-modules/ptpython/default.nix
+++ b/pkgs/development/python-modules/ptpython/default.nix
@@ -31,8 +31,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "An advanced Python REPL";
+    homepage = "https://github.com/prompt-toolkit/ptpython";
     license = licenses.bsd3;
     maintainers = with maintainers; [ mlieberman85 ];
-    platforms = platforms.all;
   };
 }
