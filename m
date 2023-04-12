From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.ovh: update meta
Date: Wed, 12 Apr 2023 19:42:16 +0000
Message-ID: <225934.patch.f90ad2b3e2e7@nixpkgs.nixlore.dev>
In-Reply-To: <225934@nixpkgs.nixlore.dev>
References: <225934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225934/commits/f90ad2b3e2e760452d55b39a70a5ea82b4115787
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ovh/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ovh/default.nix b/pkgs/development/python-modules/ovh/default.nix
index a8b769ff905b..4cb47f7b3cce 100644
--- a/pkgs/development/python-modules/ovh/default.nix
+++ b/pkgs/development/python-modules/ovh/default.nix
@@ -40,10 +40,11 @@ buildPythonPackage rec {
       -e test_init_from_custom_config
   '';
 
-  meta = {
+  meta = with lib; {
     description = "Thin wrapper around OVH's APIs";
     homepage = "https://github.com/ovh/python-ovh";
-    license = lib.licenses.bsd2;
-    maintainers = [ lib.maintainers.makefu ];
+    changelog = "https://github.com/ovh/python-ovh/blob/v${version}/CHANGELOG.md";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ makefu ];
   };
 }
