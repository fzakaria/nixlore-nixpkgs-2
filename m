From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] python3Packages.watchdog: 2.1.2 -> 2.1.3
Date: Thu, 08 Jul 2021 12:35:32 +0000
Message-ID: <129643.patch.09210a8442d2@nixpkgs.nixlore.dev>
In-Reply-To: <129643@nixpkgs.nixlore.dev>
References: <129643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129643/commits/09210a8442d2d4a7817711eb9c9095f055e9bc5c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/watchdog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/watchdog/default.nix b/pkgs/development/python-modules/watchdog/default.nix
index e5d742bef28d..f9c90d0b8871 100644
--- a/pkgs/development/python-modules/watchdog/default.nix
+++ b/pkgs/development/python-modules/watchdog/default.nix
@@ -13,11 +13,11 @@
 
 buildPythonPackage rec {
   pname = "watchdog";
-  version = "2.1.2";
+  version = "2.1.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-AjfbTZAkhZvqJ9DvtZ/nXu8pCDP9mIuOrXqHmwMIwts=";
+    sha256 = "0ifx2mj63bbh97nbsvy9rarmldkc6lnlqrkkp2s6vaq2hs76l8z5";
   };
 
   buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
