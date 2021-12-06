From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/manual: add treewide change syntax
Date: Mon, 06 Dec 2021 12:49:43 +0000
Message-ID: <148996.patch.8709490e60f4@nixpkgs.nixlore.dev>
In-Reply-To: <148996@nixpkgs.nixlore.dev>
References: <148996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148996/commits/8709490e60f42c4fcd402eb96cdfaa93f86669ae
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/contributing/submitting-changes.chapter.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
index 221ba3006194..4d34eb7ee024 100644
--- a/doc/contributing/submitting-changes.chapter.md
+++ b/doc/contributing/submitting-changes.chapter.md
@@ -28,7 +28,7 @@
 - Format the commit in a following way:
 
   ```
-  (pkg-name | nixos/<module>): (from -> to | init at version | refactor | etc)
+  ((<pkg-name> | treewide) | nixos/(<module> | treewide)): (from -> to | init at version | refactor | etc)
   Additional information.
   ```
 
@@ -36,6 +36,8 @@
     - `nginx: init at 2.0.1`
     - `firefox: 54.0.1 -> 55.0`
     - `nixos/hydra: add bazBaz option`
+    - `nixos/treewide: escape pkgs reference in examples and descriptions`
+    - `treewide: gnome2.gtk -> gtk2`
     - `nixos/nginx: refactor config generation`
 
 - Test your changes. If you work with
