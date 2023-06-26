From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.mt-940: 4.28.0 -> 4.30.0
Date: Mon, 26 Jun 2023 04:25:54 +0000
Message-ID: <239866.patch.8396ec6f6d68@nixpkgs.nixlore.dev>
In-Reply-To: <239866@nixpkgs.nixlore.dev>
References: <239866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239866/commits/8396ec6f6d68c2eff29b5a74aee1f47c0c26b35b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mt-940/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mt-940/default.nix b/pkgs/development/python-modules/mt-940/default.nix
index ae455229035d..06a7430e662a 100644
--- a/pkgs/development/python-modules/mt-940/default.nix
+++ b/pkgs/development/python-modules/mt-940/default.nix
@@ -3,12 +3,12 @@
 }:
 
 buildPythonPackage rec {
-  version = "4.28.0";
+  version = "4.30.0";
   pname = "mt-940";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ydTOaijDmA2ogIONzRMMoz+5jr99qxWM1zzGGzg7f2Q=";
+    hash = "sha256-2hTi7ITWxuhWBNKmuKgAsI7GAANRrN5QHEHrZigZKVw=";
   };
 
   propagatedBuildInputs = lib.optional (!isPy3k) enum34;
