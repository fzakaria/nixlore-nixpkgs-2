From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-pytz: 2021.1.0 -> 2021.1.2
Date: Mon, 09 Aug 2021 21:50:40 +0000
Message-ID: <133299.patch.3b4a209f8754@nixpkgs.nixlore.dev>
In-Reply-To: <133299@nixpkgs.nixlore.dev>
References: <133299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133299/commits/3b4a209f87548467c94438be6db7f6648d652e5e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-pytz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-pytz/default.nix b/pkgs/development/python-modules/types-pytz/default.nix
index 2fc5cc0d4503..23a390e1e381 100644
--- a/pkgs/development/python-modules/types-pytz/default.nix
+++ b/pkgs/development/python-modules/types-pytz/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "types-pytz";
-  version = "2021.1.0";
+  version = "2021.1.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0hzjz6wgzfyybcfli4rpmfxk49cn6x3slbs2xdmlnckvlahs5pxd";
+    sha256 = "sha256-RIgooG8qqoQOVzZNhmxmFkWgReUy+Bfk8QyMOrK2ZlE=";
   };
 
   # Modules doesn't have tests
