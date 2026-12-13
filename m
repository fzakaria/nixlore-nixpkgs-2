From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonrpclib-pelix: 1.2.0 -> 1.2.1
Date: Sun, 13 Dec 2026 11:24:47 +0000
Message-ID: <601805.patch.0c586e212db5@nixpkgs.nixlore.dev>
In-Reply-To: <601805@nixpkgs.nixlore.dev>
References: <601805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601805/commits/0c586e212db567fb2631be4e7857218d8c9fd446
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonrpclib-pelix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonrpclib-pelix/default.nix b/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
index 8a83cfda81a9..a0ee9056e707 100644
--- a/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
+++ b/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "jsonrpclib-pelix";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "jsonrpclib_pelix";
     inherit version;
-    hash = "sha256-NTtmcHwPxCY+3I/Wu9Rxt67egjqD5NvxYUsMg67iDxg=";
+    hash = "sha256-9nNFQUSxVP+BToaY8yyIaFtVH1yU7It3xNqwcovvpa4=";
   };
 
   build-system = [ setuptools ];
