From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s3fs: 1.97 -> 1.98
Date: Sun, 13 Dec 2026 08:32:15 +0000
Message-ID: <601742.patch.e0f411aec54f@nixpkgs.nixlore.dev>
In-Reply-To: <601742@nixpkgs.nixlore.dev>
References: <601742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601742/commits/e0f411aec54feff29007fe7dbcbbd4b7683f51e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s3/s3fs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s3/s3fs/package.nix b/pkgs/by-name/s3/s3fs/package.nix
index e9b4f107c48f..ffb9c5d2cdb1 100644
--- a/pkgs/by-name/s3/s3fs/package.nix
+++ b/pkgs/by-name/s3/s3fs/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s3fs-fuse";
-  version = "1.97";
+  version = "1.98";
 
   src = fetchFromGitHub {
     owner = "s3fs-fuse";
     repo = "s3fs-fuse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iggSIrmxnhINdzJm60yTWkmDwUWJRNNVqwHGd2Lb7lw=";
+    hash = "sha256-KdlwpWMSmFccpci1ho9LUK5nE+knf5u/vwFKKZKQ26o=";
   };
 
   buildInputs = [
