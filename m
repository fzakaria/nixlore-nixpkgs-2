From: "Roger Qiu" <roger.qiu@matrix.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/python-modules/aioitertools/default.nix
Date: Thu, 20 Aug 2020 02:57:21 +0000
Message-ID: <95828.patch.fd43b975ba61@nixpkgs.nixlore.dev>
In-Reply-To: <95828@nixpkgs.nixlore.dev>
References: <95828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95828/commits/fd43b975ba610ebf284a2bd5743ee9955e4635f8
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/aioitertools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aioitertools/default.nix b/pkgs/development/python-modules/aioitertools/default.nix
index 0f61c4732a80..7cb0a91b6645 100644
--- a/pkgs/development/python-modules/aioitertools/default.nix
+++ b/pkgs/development/python-modules/aioitertools/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     sha256 = "0xw1gg2c6zpw9s7i7q34qf0qxqdfj8nc2k1xnzqpw5q315db071l";
   };
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = lib.optionals (pythonAtLeast "3.7") [
     typing-extensions
   ];
 
