From: "Denys Pavlov" <me@denys.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlite-utils: 3.17.1 -> 3.19
Date: Wed, 08 Dec 2021 19:57:38 +0000
Message-ID: <149705.patch.a5beec377348@nixpkgs.nixlore.dev>
In-Reply-To: <149705@nixpkgs.nixlore.dev>
References: <149705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149705/commits/a5beec3773482abaea706b4d2a5bde82a613f163
X-GitHub-Login: meatcar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlite-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlite-utils/default.nix b/pkgs/development/python-modules/sqlite-utils/default.nix
index b2715b4d29ed..422220c15e11 100644
--- a/pkgs/development/python-modules/sqlite-utils/default.nix
+++ b/pkgs/development/python-modules/sqlite-utils/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage rec {
   pname = "sqlite-utils";
-  version = "3.17.1";
+  version = "3.19";
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0cfde0c46a2d4c09d6df8609fe53642bc3ab443bcef3106d8f1eabeb3fccbe3d";
+    sha256 = "sha256-UJCZ/OXyX6rabna2+5Do71ug8XFRd5M6gWcYvgyOckQ=";
   };
 
   postPatch = ''
