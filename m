From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python310Packages.fastapi: add changelog to meta
Date: Sat, 01 Oct 2022 15:10:46 +0000
Message-ID: <193923.patch.b6f28eb1317c@nixpkgs.nixlore.dev>
In-Reply-To: <193923@nixpkgs.nixlore.dev>
References: <193923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193923/commits/b6f28eb1317c0137382e830485c9593f927bf283
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastapi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index f42188fb13ee..c5a155c3bf7f 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -93,6 +93,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Web framework for building APIs";
     homepage = "https://github.com/tiangolo/fastapi";
+    changelog = "https://github.com/tiangolo/fastapi/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ wd15 ];
   };
