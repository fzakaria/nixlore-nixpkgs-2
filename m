From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.fastapi: add chagnelog to meta
Date: Fri, 27 Jan 2023 21:48:23 +0000
Message-ID: <213025.patch.9e4d135384f1@nixpkgs.nixlore.dev>
In-Reply-To: <213025@nixpkgs.nixlore.dev>
References: <213025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213025/commits/9e4d135384f1632601c1cab538e4510745004b42
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastapi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index 37671597fc84..776eea1db770 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -95,6 +95,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Web framework for building APIs";
     homepage = "https://github.com/tiangolo/fastapi";
+    changelog = "https://github.com/tiangolo/fastapi/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ wd15 ];
   };
