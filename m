From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.pylibmc: remove whitespace
Date: Sat, 06 Aug 2022 04:44:53 +0000
Message-ID: <185359.patch.4244408aa6ea@nixpkgs.nixlore.dev>
In-Reply-To: <185359@nixpkgs.nixlore.dev>
References: <185359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185359/commits/4244408aa6ea264f4b054799bfda7b29632d0fc1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibmc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylibmc/default.nix b/pkgs/development/python-modules/pylibmc/default.nix
index a7018b38c7bc..039c793f20b2 100644
--- a/pkgs/development/python-modules/pylibmc/default.nix
+++ b/pkgs/development/python-modules/pylibmc/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   version = "1.6.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7"; 
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
