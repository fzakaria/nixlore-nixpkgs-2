From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.fastapi: changelog to meta
Date: Thu, 18 May 2023 17:40:11 +0000
Message-ID: <232674.patch.a21411a1a5aa@nixpkgs.nixlore.dev>
In-Reply-To: <232674@nixpkgs.nixlore.dev>
References: <232674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232674/commits/a21411a1a5aa6347f2bb5d14e65730cdb26b1799
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastapi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index c0c4b36d3439..a60cb249e0c0 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -101,6 +101,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Web framework for building APIs";
     homepage = "https://github.com/tiangolo/fastapi";
+    changelog = "https://github.com/tiangolo/fastapi/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ wd15 ];
   };
