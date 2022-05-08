From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.pydeck: remove default format specification
Date: Sun, 08 May 2022 11:58:12 +0000
Message-ID: <172055.patch.4c6c9020411a@nixpkgs.nixlore.dev>
In-Reply-To: <172055@nixpkgs.nixlore.dev>
References: <172055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172055/commits/4c6c9020411ad5be142003ef0402aa399abe7fe6
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydeck/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
index 1965faa95dc6..636a8487a12d 100644
--- a/pkgs/development/python-modules/pydeck/default.nix
+++ b/pkgs/development/python-modules/pydeck/default.nix
@@ -14,7 +14,6 @@
 buildPythonPackage rec {
   pname = "pydeck";
   version = "0.7.1";
-  format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
