From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.groestlcoin_hash: change license to MIT
Date: Mon, 26 Dec 2022 14:15:39 +0000
Message-ID: <207834.patch.a09b4ff7f82b@nixpkgs.nixlore.dev>
In-Reply-To: <207834@nixpkgs.nixlore.dev>
References: <207834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207834/commits/a09b4ff7f82b55cb78bc43610e0e3955973a8c02
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/groestlcoin_hash/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/groestlcoin_hash/default.nix b/pkgs/development/python-modules/groestlcoin_hash/default.nix
index 859573d1ca53..477ff19e33ab 100644
--- a/pkgs/development/python-modules/groestlcoin_hash/default.nix
+++ b/pkgs/development/python-modules/groestlcoin_hash/default.nix
@@ -21,6 +21,6 @@ buildPythonPackage rec {
     description = "Bindings for groestl key derivation function library used in Groestlcoin";
     homepage = "https://pypi.org/project/groestlcoin_hash/";
     maintainers = with maintainers; [ gruve-p ];
-    license = licenses.unfree;
+    license = licenses.mit;
   };
 }
