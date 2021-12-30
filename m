From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.osqp: 0.6.2.post0 -> 0.6.2.post4
Date: Thu, 30 Dec 2021 18:42:29 +0000
Message-ID: <152771.patch.718a42bd39d2@nixpkgs.nixlore.dev>
In-Reply-To: <152771@nixpkgs.nixlore.dev>
References: <152771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152771/commits/718a42bd39d26d1db0093104aae6fd8aed0a6514
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osqp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
index 1db266e116d4..da0b4af87294 100644
--- a/pkgs/development/python-modules/osqp/default.nix
+++ b/pkgs/development/python-modules/osqp/default.nix
@@ -13,11 +13,11 @@
 
 buildPythonPackage rec {
   pname = "osqp";
-  version = "0.6.2.post0";
+  version = "0.6.2.post4";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "5f0695f26a3bef0fae91254bc283fab790dcca0064bfe0f425167f9c9e8b4cbc";
+    sha256 = "23831d407c52a67789e0490257f91a62b86ddeaf31dbcdefb7d3801e56596154";
   };
 
   nativeBuildInputs = [ cmake ];
