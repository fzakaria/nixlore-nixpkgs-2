From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.colorlog: switch to pytestCheckHook
Date: Thu, 14 Jan 2021 15:23:07 +0000
Message-ID: <109371.patch.0eb68911678b@nixpkgs.nixlore.dev>
In-Reply-To: <109371@nixpkgs.nixlore.dev>
References: <109371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109371/commits/0eb68911678b63ae36c8ef7959c02e7fe5b1b0bc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colorlog/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/colorlog/default.nix b/pkgs/development/python-modules/colorlog/default.nix
index d914240eca29..0740ee33b5f1 100644
--- a/pkgs/development/python-modules/colorlog/default.nix
+++ b/pkgs/development/python-modules/colorlog/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
 
   checkInputs = [ pytestCheckHook ];
 
-  pythonImportsCheck =  [ "colorlog" ];
+  pythonImportsCheck = [ "colorlog" ];
 
   meta = with lib; {
     description = "Log formatting with colors";
