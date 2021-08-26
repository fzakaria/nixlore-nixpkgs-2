From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.parsedatetime: fix typo, update meta
Date: Thu, 26 Aug 2021 14:05:40 +0000
Message-ID: <135799.patch.a0cf73d8d8f3@nixpkgs.nixlore.dev>
In-Reply-To: <135799@nixpkgs.nixlore.dev>
References: <135799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135799/commits/a0cf73d8d8f3d490c0b96d63f6381636f711d1a7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parsedatetime/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/parsedatetime/default.nix b/pkgs/development/python-modules/parsedatetime/default.nix
index c6a4d193920b..4b42071f01fb 100644
--- a/pkgs/development/python-modules/parsedatetime/default.nix
+++ b/pkgs/development/python-modules/parsedatetime/default.nix
@@ -29,11 +29,12 @@ buildPythonPackage rec {
     "testFloat"
   ];
 
-  pythonImportChecks = [ "parsedatetime" ];
+  pythonImportsCheck = [ "parsedatetime" ];
 
   meta = with lib; {
     description = "Parse human-readable date/time text";
     homepage = "https://github.com/bear/parsedatetime";
     license = licenses.asl20;
+    maintainers = with maintainers; [ ];
   };
 }
