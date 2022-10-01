From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python310Packages.starlette: add changelog to meta
Date: Sat, 01 Oct 2022 15:10:42 +0000
Message-ID: <193923.patch.37f0e929548d@nixpkgs.nixlore.dev>
In-Reply-To: <193923@nixpkgs.nixlore.dev>
References: <193923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193923/commits/37f0e929548d01814b5cc3a476d3bd6c3ec6aa1d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/starlette/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
index 4c35f8dbb696..bcbc0ae059a5 100644
--- a/pkgs/development/python-modules/starlette/default.nix
+++ b/pkgs/development/python-modules/starlette/default.nix
@@ -76,6 +76,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "The little ASGI framework that shines";
     homepage = "https://www.starlette.io/";
+    changelog = "https://github.com/encode/starlette/releases/tag/${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ wd15 ];
   };
