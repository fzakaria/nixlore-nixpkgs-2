From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.iso8601: update maintainer
Date: Mon, 26 Apr 2021 07:51:36 +0000
Message-ID: <120698.patch.5567ea0a0aea@nixpkgs.nixlore.dev>
In-Reply-To: <120698@nixpkgs.nixlore.dev>
References: <120698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120698/commits/5567ea0a0aea03c0b2a8b0c2ca60d63041d819e1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iso8601/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/iso8601/default.nix b/pkgs/development/python-modules/iso8601/default.nix
index 404833904608..d0a74f400bba 100644
--- a/pkgs/development/python-modules/iso8601/default.nix
+++ b/pkgs/development/python-modules/iso8601/default.nix
@@ -25,6 +25,6 @@ buildPythonPackage rec {
     description = "Simple module to parse ISO 8601 dates";
     homepage = "https://pyiso8601.readthedocs.io/";
     license = with licenses; [ mit ];
-    maintainers = with maintainers; [ phreedom ];
+    maintainers = with maintainers; [ fab ];
   };
 }
