From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.siobrultech-protocols: 0.9.0 -> 0.11.0
Date: Fri, 19 May 2023 05:12:57 +0000
Message-ID: <232759.patch.3dd46b2efe91@nixpkgs.nixlore.dev>
In-Reply-To: <232759@nixpkgs.nixlore.dev>
References: <232759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232759/commits/3dd46b2efe91abcc3358b5bd5d9d1f74f5cd4f26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/siobrultech-protocols/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/siobrultech-protocols/default.nix b/pkgs/development/python-modules/siobrultech-protocols/default.nix
index 5a4d6e0cafd0..5ac4dd5de9f4 100644
--- a/pkgs/development/python-modules/siobrultech-protocols/default.nix
+++ b/pkgs/development/python-modules/siobrultech-protocols/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "siobrultech-protocols";
-  version = "0.9.0";
+  version = "0.11.0";
 
   disabled = pythonOlder "3.8";
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "sdwilsh";
     repo = "siobrultech-protocols";
     rev = "refs/tags/v${version}";
-    hash = "sha256-8qhg7PX4u4vN2+hWXzFjC1ZzgCEhkSr9Fn58Lc4E76c=";
+    hash = "sha256-dVYlfmKs8/VXln5if0YeZK0lxxcM46PgckkZNJBh+ys=";
   };
 
   nativeCheckInputs = [
