From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/labmath/default.nix
Date: Sun, 28 Mar 2021 13:07:35 +0000
Message-ID: <117882.patch.3db86c9aaa0a@nixpkgs.nixlore.dev>
In-Reply-To: <117882@nixpkgs.nixlore.dev>
References: <117882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117882/commits/3db86c9aaa0a62b87fd053a4a7620f1b7013a5eb
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/labmath/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/labmath/default.nix b/pkgs/development/python-modules/labmath/default.nix
index ea5dcff08cbf..24018fd7420e 100644
--- a/pkgs/development/python-modules/labmath/default.nix
+++ b/pkgs/development/python-modules/labmath/default.nix
@@ -20,6 +20,5 @@ buildPythonPackage rec {
     description = "Module for basic math in the general vicinity of computational number theory";
     license = licenses.mit;
     maintainers = with maintainers; [ siraben ];
-    platforms = platforms.all;
   };
 }
