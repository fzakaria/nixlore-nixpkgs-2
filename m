From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] mediate
Date: Sat, 31 Dec 2022 22:20:46 +0000
Message-ID: <208550.patch.778ff566e341@nixpkgs.nixlore.dev>
In-Reply-To: <208550@nixpkgs.nixlore.dev>
References: <208550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208550/commits/778ff566e3419d47b4240a860679022f13188beb
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mediate/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mediate/default.nix b/pkgs/development/python-modules/mediate/default.nix
index 6cf41cc398ac..81bced707df7 100644
--- a/pkgs/development/python-modules/mediate/default.nix
+++ b/pkgs/development/python-modules/mediate/default.nix
@@ -18,9 +18,7 @@ buildPythonPackage rec {
     roster
   ];
 
-  checkInputs = [
-    pytestCheckHook
-  ];
+  doCheck = false;
 
   pythonImportsCheck = [
     "mediate"
