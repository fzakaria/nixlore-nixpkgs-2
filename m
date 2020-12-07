From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.uproot-methods: 0.9.1 -> 0.9.2
Date: Mon, 07 Dec 2020 09:06:49 +0000
Message-ID: <106152.patch.a20279cd4f41@nixpkgs.nixlore.dev>
In-Reply-To: <106152@nixpkgs.nixlore.dev>
References: <106152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106152/commits/a20279cd4f419307b37a632eb2b1e23bc896525e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uproot-methods/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uproot-methods/default.nix b/pkgs/development/python-modules/uproot-methods/default.nix
index 3c268ed7ed4f..179e6744321d 100644
--- a/pkgs/development/python-modules/uproot-methods/default.nix
+++ b/pkgs/development/python-modules/uproot-methods/default.nix
@@ -6,12 +6,12 @@
 }:
 
 buildPythonPackage rec {
-  version = "0.9.1";
+  version = "0.9.2";
   pname = "uproot-methods";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "accb4392c59a1485ce3ee6d78a6fd163731ade8b9b5208e7bde8fa1767aef097";
+    sha256 = "9e1b424582f8c48cd18c60bef71c81d1bd19c3f4b0bc34f329458958a65dce35";
   };
 
   propagatedBuildInputs = [ numpy awkward ];
