From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyintesishome: 2.5.0 -> 2.6.0
Date: Sun, 13 Dec 2026 04:11:31 +0000
Message-ID: <601666.patch.65727b6dd953@nixpkgs.nixlore.dev>
In-Reply-To: <601666@nixpkgs.nixlore.dev>
References: <601666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601666/commits/65727b6dd9536f23ef2ebd8111736608d5787b55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyintesishome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyintesishome/default.nix b/pkgs/development/python-modules/pyintesishome/default.nix
index eef6b9489544..e2ea9b0adb99 100644
--- a/pkgs/development/python-modules/pyintesishome/default.nix
+++ b/pkgs/development/python-modules/pyintesishome/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyintesishome";
-  version = "2.5.0";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jnimmo";
     repo = "pyIntesisHome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ICwwvg7zJVdXP42W4ZtWEnztW3HthHZ0z3OEUoSfjqM=";
+    hash = "sha256-T6XZm/rJrySvXfiUVpsp12BCtRg5lWtfJ11C0W4x5J4=";
   };
 
   build-system = [ setuptools ];
