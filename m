From: "Steven Keuchel" <steven.keuchel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gn: 2020-03-09 -> 2024-05-13
Date: Wed, 15 Mar 2023 11:31:41 +0000
Message-ID: <221306.patch.e0b3df477bb5@nixpkgs.nixlore.dev>
In-Reply-To: <221306@nixpkgs.nixlore.dev>
References: <221306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221306/commits/e0b3df477bb5b495e1b91b511bc8f76853975e38
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gn/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gn/default.nix b/pkgs/development/tools/build-managers/gn/default.nix
index 508a821d7495..c3af8fe72dd0 100644
--- a/pkgs/development/tools/build-managers/gn/default.nix
+++ b/pkgs/development/tools/build-managers/gn/default.nix
@@ -1,10 +1,10 @@
 { callPackage, ... } @ args:
 
 callPackage ./generic.nix args {
-  # Note: Please use the recommended version for Chromium, e.g.:
-  # https://git.archlinux.org/svntogit/packages.git/tree/trunk/chromium-gn-version.sh?h=packages/gn
-  rev = "fd3d768bcfd44a8d9639fe278581bd9851d0ce3a";
-  revNum = "1718"; # git describe HEAD --match initial-commit | cut -d- -f3
-  version = "2020-03-09";
-  sha256 = "1asc14y8by7qcn10vbk467hvx93s30pif8r0brissl0sihsaqazr";
+  # Note: Please use the recommended version for Chromium stabe, i.e. from
+  # <nixpkgs>/pkgs/applications/networking/browsers/chromium/upstream-info.nix
+  rev = "df98b86690c83b81aedc909ded18857296406159";
+  revNum = "2168"; # git describe $rev --match initial-commit | cut -d- -f3
+  version = "2024-05-13";
+  sha256 = "sha256-mNoQeHSSM+rhR0UHrpbyzLJC9vFqfxK1SD0X8GiRsqw=";
 }
