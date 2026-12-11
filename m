From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.gattlib: add pkgs.boost
Date: Fri, 11 Dec 2026 15:23:25 +0000
Message-ID: <600851.patch.5f0872ce94d5@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/5f0872ce94d56353aeb69a026ff1c91cb0f86b2e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152325.p3NJzXTyoPhov3qPPCffjy0KnIto74IrVceGxEKxj-0@z>

---
 pkgs/development/python-modules/gattlib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gattlib/default.nix b/pkgs/development/python-modules/gattlib/default.nix
index 3073ee291ddc..3ed63c1f1c19 100644
--- a/pkgs/development/python-modules/gattlib/default.nix
+++ b/pkgs/development/python-modules/gattlib/default.nix
@@ -12,6 +12,7 @@
   bluez,
   boost,
   glib,
+  pkgs,
 }:
 
 buildPythonPackage rec {
@@ -50,6 +51,7 @@ buildPythonPackage rec {
   buildInputs = [
     bluez
     boost
+    pkgs.boost
     glib
   ];
 
