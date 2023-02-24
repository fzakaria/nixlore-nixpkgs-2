From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.commoncode: update disabled
Date: Fri, 24 Feb 2023 07:10:09 +0000
Message-ID: <217979.patch.0ea90eb0b6cb@nixpkgs.nixlore.dev>
In-Reply-To: <217979@nixpkgs.nixlore.dev>
References: <217979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217979/commits/0ea90eb0b6cb1f83b0046131fae3a92b89c9e9b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/commoncode/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/commoncode/default.nix b/pkgs/development/python-modules/commoncode/default.nix
index ce7546834084..117f5f1b2b1e 100644
--- a/pkgs/development/python-modules/commoncode/default.nix
+++ b/pkgs/development/python-modules/commoncode/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   version = "31.0.2";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
