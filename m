From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.libpyfoscam: 1.1 -> 1.2.1
Date: Tue, 18 Oct 2022 10:49:56 +0000
Message-ID: <196572.patch.cb58081fae18@nixpkgs.nixlore.dev>
In-Reply-To: <196572@nixpkgs.nixlore.dev>
References: <196572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196572/commits/cb58081fae1805f79efa2a5f914ea390a140d955
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libpyfoscam/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libpyfoscam/default.nix b/pkgs/development/python-modules/libpyfoscam/default.nix
index 3f7eaad8ce81..e9a5528b07d9 100644
--- a/pkgs/development/python-modules/libpyfoscam/default.nix
+++ b/pkgs/development/python-modules/libpyfoscam/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "libpyfoscam";
-  version = "1.1";
+  version = "1.2.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "c274cafd2c6493ab397fe9f0f8aae0b2c35c7c661fe76dde3bd2f1cd56b8fc32";
+    sha256 = "sha256-2E6zQT86UEOKoFnAfXfeWt352HIdOQZBGy5vR0WQO6Y=";
   };
 
   # tests need access to a camera
