From: "Leandro Reina" <leandro.reina@ororatech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix comment's list of package sets
Date: Mon, 04 Sep 2023 12:44:19 +0000
Message-ID: <253261.patch.12a76db671f0@nixpkgs.nixlore.dev>
In-Reply-To: <253261@nixpkgs.nixlore.dev>
References: <253261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253261/commits/12a76db671f0a5d129f04663b7893521b730b344
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/stage.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 5dcbdcd5c4a44..382738fede8ab 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -177,8 +177,12 @@ let
   # following package sets are provided:
   #
   # - pkgsCross.<system> where system is a member of lib.systems.examples
+  # - pkgsNative
+  # - pkgsLLVM
   # - pkgsMusl
   # - pkgsi686Linux
+  # - pkgsx86_64Darwin
+  # - pkgsStatic
   otherPackageSets = self: super: {
     # This maps each entry in lib.systems.examples to its own package
     # set. Each of these will contain all packages cross compiled for
