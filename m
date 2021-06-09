From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/wled/default.nix
Date: Wed, 09 Jun 2021 07:10:32 +0000
Message-ID: <126319.patch.d2b06a1c2d6c@nixpkgs.nixlore.dev>
In-Reply-To: <126319@nixpkgs.nixlore.dev>
References: <126319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126319/commits/d2b06a1c2d6cbdc49dc7ef77461879895f0f7ca6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wled/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wled/default.nix b/pkgs/development/python-modules/wled/default.nix
index d28c77a8c283..973393a8932e 100644
--- a/pkgs/development/python-modules/wled/default.nix
+++ b/pkgs/development/python-modules/wled/default.nix
@@ -52,7 +52,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "wled" ];
 
   meta = with lib; {
-    description = "Python client for WLED";
+    description = "Asynchronous Python client for WLED";
     homepage = "https://github.com/frenck/python-wled";
     license = licenses.mit;
     maintainers = with maintainers; [ hexa ];
