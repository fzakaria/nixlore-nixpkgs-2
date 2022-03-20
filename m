From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/towncrier/default.nix
Date: Sun, 20 Mar 2022 14:22:37 +0000
Message-ID: <164977.patch.e730c1a3e0f7@nixpkgs.nixlore.dev>
In-Reply-To: <164977@nixpkgs.nixlore.dev>
References: <164977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164977/commits/e730c1a3e0f732a290379ee54e7b2faaf81d8679
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/towncrier/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/towncrier/default.nix b/pkgs/development/python-modules/towncrier/default.nix
index d249e1172986..b039277f2019 100644
--- a/pkgs/development/python-modules/towncrier/default.nix
+++ b/pkgs/development/python-modules/towncrier/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     incremental
     jinja2
     toml
-    setuptools # ModuleNotFoundError: No module named 'pkg_resources' otherwise
+    setuptools
   ];
 
   # zope.interface collision
