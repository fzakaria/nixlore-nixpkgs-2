From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.testfixtures: 6.14.2 -> 6.15.0
Date: Tue, 01 Dec 2020 09:31:08 +0000
Message-ID: <105565.patch.ece4498b4e0e@nixpkgs.nixlore.dev>
In-Reply-To: <105565@nixpkgs.nixlore.dev>
References: <105565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105565/commits/ece4498b4e0ebcf9d2e5a14196d4298fee3a1172
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 pkgs/development/python-modules/testfixtures/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/testfixtures/default.nix b/pkgs/development/python-modules/testfixtures/default.nix
index 7a52c4c41926..73fe8c2efe68 100644
--- a/pkgs/development/python-modules/testfixtures/default.nix
+++ b/pkgs/development/python-modules/testfixtures/default.nix
@@ -3,11 +3,11 @@
 
 buildPythonPackage rec {
   pname = "testfixtures";
-  version = "6.14.2";
+  version = "6.15.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "14d9907390f5f9c7189b3d511b64f34f1072d07cc13b604a57e1bb79029376e3";
+    sha256 = "1hnfl8b2fw73xm7l99glff0b62sdzfl4lp6fm092v0mdpp7pg7s0";
   };
 
   checkInputs = [ pytest mock sybil zope_component twisted ];
