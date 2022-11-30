From: "tpob" <tpob@tpob.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] change description
Date: Wed, 30 Nov 2022 08:36:22 +0000
Message-ID: <203725.patch.8c5f5b724b4d@nixpkgs.nixlore.dev>
In-Reply-To: <203725@nixpkgs.nixlore.dev>
References: <203725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203725/commits/8c5f5b724b4dda4e670b632e0381099f931ccf8e
X-GitHub-Login: TTTPOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/radian/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
index 5542ac1390ad..9f1f44145c9e 100644
--- a/pkgs/development/python-modules/radian/default.nix
+++ b/pkgs/development/python-modules/radian/default.nix
@@ -51,7 +51,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "radian" ];
 
   meta = with lib; {
-    description = "A 21 century R console.";
+    description = "A 21 century R console";
     homepage = "https://github.com/randy3k/radian";
     license = licenses.mit;
     maintainers = with maintainers; [ jdreaver ];
