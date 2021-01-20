From: "Jacek Generowicz" <jacg@my-post-office.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Change license from 'free' to 'bsd3'
Date: Wed, 20 Jan 2021 11:10:35 +0000
Message-ID: <110138.patch.0816125093a3@nixpkgs.nixlore.dev>
In-Reply-To: <110138@nixpkgs.nixlore.dev>
References: <110138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110138/commits/0816125093a3341023295ab8726dd5162c810022
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/pytest-instafail/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-instafail/default.nix b/pkgs/development/python-modules/pytest-instafail/default.nix
index 56069088ba26..472a8b4b7b37 100644
--- a/pkgs/development/python-modules/pytest-instafail/default.nix
+++ b/pkgs/development/python-modules/pytest-instafail/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   meta = {
     description = "pytest plugin that shows failures and errors instantly instead of waiting until the end of test session";
     homepage = "https://github.com/pytest-dev/pytest-instafail";
-    license = lib.licenses.free;
+    license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.jacg ];
   };
 }
