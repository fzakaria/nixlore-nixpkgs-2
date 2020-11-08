From: "Alexander Sosedkin" <monk@unboiled.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] [20.09] python3Packages.nixpkgs: unmark as broken
Date: Sun, 08 Nov 2020 16:29:02 +0000
Message-ID: <103151.patch.9a715d7b38d5@nixpkgs.nixlore.dev>
In-Reply-To: <103151@nixpkgs.nixlore.dev>
References: <103151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103151/commits/9a715d7b38d5f5f7becd9528f4b5a8380d2284bf
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nixpkgs/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/nixpkgs/default.nix b/pkgs/development/python-modules/nixpkgs/default.nix
index 769292c7de73..7df6d72c55c4 100644
--- a/pkgs/development/python-modules/nixpkgs/default.nix
+++ b/pkgs/development/python-modules/nixpkgs/default.nix
@@ -24,7 +24,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/t184256/nixpkgs-python-importer";
     license = licenses.mit;
     maintainers = with maintainers; [ t184256 ];
-    broken = true;
   };
 
 }
