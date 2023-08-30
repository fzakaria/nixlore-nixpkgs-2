From: "Dawid Dziurla" <dawidd0811@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molecule: 6.0.1 -> 6.0.2
Date: Wed, 30 Aug 2023 10:51:44 +0000
Message-ID: <252322.patch.d81bfd82ff16@nixpkgs.nixlore.dev>
In-Reply-To: <252322@nixpkgs.nixlore.dev>
References: <252322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252322/commits/d81bfd82ff1626249c91eb87d2f02e387083fc93
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/molecule/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
index 7aa314306e931..e62ee8fb29db0 100644
--- a/pkgs/development/python-modules/molecule/default.nix
+++ b/pkgs/development/python-modules/molecule/default.nix
@@ -19,12 +19,12 @@
 
 buildPythonPackage rec {
   pname = "molecule";
-  version = "6.0.1";
+  version = "6.0.2";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ssARHVtEp3pW7364WhxhtHAWW5fRFXiioWgEczTI3yM=";
+    hash = "sha256-uRk1P3mXRt5gsWonV1YneD45wmj98vKqA3LwFix7VHg=";
   };
 
   nativeBuildInputs = [
