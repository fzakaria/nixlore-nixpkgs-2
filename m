From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pyvo: fix homepage
Date: Sat, 30 Apr 2022 00:28:45 +0000
Message-ID: <170954.patch.1658cba6e8d2@nixpkgs.nixlore.dev>
In-Reply-To: <170954@nixpkgs.nixlore.dev>
References: <170954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170954/commits/1658cba6e8d2ef2bdf77040b372375a8b6b515d7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyvo/default.nix b/pkgs/development/python-modules/pyvo/default.nix
index 715cf0196aa4..c04c70ebc60a 100644
--- a/pkgs/development/python-modules/pyvo/default.nix
+++ b/pkgs/development/python-modules/pyvo/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Astropy affiliated package for accessing Virtual Observatory data and services";
-    homepage = "github.com/astropy/pyvo";
+    homepage = "https://github.com/astropy/pyvo";
     license = licenses.bsd3;
     maintainers = with maintainers; [ smaret ];
   };
