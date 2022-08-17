From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.ansible-core: 2.13.2 -> 2.13.3
Date: Wed, 17 Aug 2022 04:51:08 +0000
Message-ID: <187060.patch.ad11dded273d@nixpkgs.nixlore.dev>
In-Reply-To: <187060@nixpkgs.nixlore.dev>
References: <187060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187060/commits/ad11dded273dd8588c713936c6abb4c00d21136e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 2b01eff0b91f..3c426cf7469a 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -24,11 +24,11 @@
 
 buildPythonPackage rec {
   pname = "ansible-core";
-  version = "2.13.2";
+  version = "2.13.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-t3nQ5VqXcXwO5ehrSGqmfAfCgJ70d74qyErQkajdLds=";
+    sha256 = "sha256-7sUEJTD/HAyNE6NvoEfG3ZFX7+79RkqFa0zji+TNGYg=";
   };
 
   # ansible_connection is already wrapped, so don't pass it through
