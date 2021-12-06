From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] CONTRIBUTING.md: add treewide change syntax
Date: Mon, 06 Dec 2021 12:49:42 +0000
Message-ID: <148996.patch.d1ce8babd564@nixpkgs.nixlore.dev>
In-Reply-To: <148996@nixpkgs.nixlore.dev>
References: <148996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148996/commits/d1ce8babd56425a3806cefb1fc7974843ac447e6
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CONTRIBUTING.md | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index e3a18c6e7eb4..092480e62ce1 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -14,7 +14,7 @@ under the terms of [COPYING](COPYING), which is an MIT-like license.
 * Format the commit messages in the following way:
 
   ```
-  (pkg-name | nixos/<module>): (from -> to | init at version | refactor | etc)
+  ((<pkg-name> | treewide) | nixos/(<module> | treewide)): (from -> to | init at version | refactor | etc)
 
   (Motivation for change. Additional information.)
   ```
@@ -28,6 +28,8 @@ under the terms of [COPYING](COPYING), which is an MIT-like license.
   * nixos/hydra: add bazBaz option
 
     Dual baz behavior is needed to do foo.
+  * nixos/treewide: escape pkgs reference in examples and descriptions
+  * treewide: gnome2.gtk -> gtk2
   * nixos/nginx: refactor config generation
 
     The old config generation system used impure shell scripts and could break in specific circumstances (see #1234).
@@ -42,6 +44,10 @@ under the terms of [COPYING](COPYING), which is an MIT-like license.
 
 See the nixpkgs manual for more details on [standard meta-attributes](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes) and on how to [submit changes to nixpkgs](https://nixos.org/nixpkgs/manual/#chap-submitting-changes).
 
+### Treewide changes
+
+Changes that affect a large portion of the tree should be prefixed with `treewide:` or `nixos/treewide`.
+
 ## Writing good commit messages
 
 In addition to writing properly formatted commit messages, it's important to include relevant information so other developers can later understand *why* a change was made. While this information usually can be found by digging code, mailing list/Discourse archives, pull request discussions or upstream changes, it may require a lot of work.
