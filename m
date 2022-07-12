From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.bip_utils: 2.2.1 -> 2.5.1
Date: Tue, 12 Jul 2022 16:30:33 +0000
Message-ID: <181247.patch.3bd5c12bd055@nixpkgs.nixlore.dev>
In-Reply-To: <181247@nixpkgs.nixlore.dev>
References: <181247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181247/commits/3bd5c12bd0555d269b478a33fcab54c7b3fc2f67
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bip_utils/default.nix         | 2 ++
 .../python-modules/py-sr25519-bindings/cargo.lock.patch       | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bip_utils/default.nix b/pkgs/development/python-modules/bip_utils/default.nix
index 84be96853410..fd8c0472d90b 100644
--- a/pkgs/development/python-modules/bip_utils/default.nix
+++ b/pkgs/development/python-modules/bip_utils/default.nix
@@ -8,6 +8,7 @@
 , pynacl
 , crcmod
 , ed25519-blake2b
+, py-sr25519-bindings
 }:
 
 buildPythonPackage rec {
@@ -33,6 +34,7 @@ buildPythonPackage rec {
     pynacl
     crcmod
     ed25519-blake2b
+    py-sr25519-bindings
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/development/python-modules/py-sr25519-bindings/cargo.lock.patch b/pkgs/development/python-modules/py-sr25519-bindings/cargo.lock.patch
index ea5565e29239..c36fd3eab4d9 100644
--- a/pkgs/development/python-modules/py-sr25519-bindings/cargo.lock.patch
+++ b/pkgs/development/python-modules/py-sr25519-bindings/cargo.lock.patch
@@ -327,9 +327,9 @@ index 0000000..10c2a53
 +
 +[[package]]
 +name = "pyo3"
-+version = "0.10.1"
++version = "0.15.1"
 +source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "80348539d1fa3fde72728c3fe9d750ec92c39e89908a774eda074289578c8d33"
++checksum = "7cf01dbf1c05af0a14c7779ed6f3aa9deac9c3419606ac9de537a2d649005720"
 +dependencies = [
 + "indoc",
 + "inventory",
