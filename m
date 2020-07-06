From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.requests-aws4auth: 0.9 -> 1.0
Date: Mon, 06 Jul 2020 17:57:50 +0000
Message-ID: <92488.patch.53f90cc9d1b1@nixpkgs.nixlore.dev>
In-Reply-To: <92488@nixpkgs.nixlore.dev>
References: <92488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92488/commits/53f90cc9d1b1ae13bca944332829d7f909422a38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/requests-aws4auth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/requests-aws4auth/default.nix b/pkgs/development/python-modules/requests-aws4auth/default.nix
index 2cbbee3c9c40..e79643f3036e 100644
--- a/pkgs/development/python-modules/requests-aws4auth/default.nix
+++ b/pkgs/development/python-modules/requests-aws4auth/default.nix
@@ -2,11 +2,11 @@
 with lib;
 buildPythonPackage rec {
   pname = "requests-aws4auth";
-  version = "0.9";
+  version = "1.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0g52a1pm53aqkc9qb5q1m918c1qy6q47c1qz63p5ilynfbs3m5y9";
+    sha256 = "1kjmvfjslv9w7nf33b6gc6dra7c2wj8djxlh4qm4ankbd3zzcl19";
   };
 
   postPatch = optionalString isPy3k ''
