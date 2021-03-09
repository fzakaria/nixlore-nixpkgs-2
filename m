From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pythonPackages: aiohttp: use pytest_6_1CheckHook
Date: Tue, 09 Mar 2021 16:14:30 +0000
Message-ID: <115564.patch.3e9efb15101d@nixpkgs.nixlore.dev>
In-Reply-To: <115564@nixpkgs.nixlore.dev>
References: <115564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115564/commits/3e9efb15101dbbc373ee9857d77f127342a707cb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ff55ede14a1..8ce35e3d5edc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -253,7 +253,7 @@ in {
   aiohomekit = callPackage ../development/python-modules/aiohomekit { };
 
   aiohttp = callPackage ../development/python-modules/aiohttp {
-    pytestCheckHook = self.pytestCheckHook.override { pytest = self.pytest_6_1; };
+    pytestCheckHook = self.pytest_6_1CheckHook;
   };
 
   aiohttp-cors = callPackage ../development/python-modules/aiohttp-cors { };
