From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] init libutp at master
Date: Sat, 24 Apr 2021 10:39:36 +0000
Message-ID: <120512.patch.c783abad2118@nixpkgs.nixlore.dev>
In-Reply-To: <120512@nixpkgs.nixlore.dev>
References: <120512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120512/commits/c783abad21184ca9082de64d2b90124cce1ddbd5
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad05948227ed..2d16e07dba4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16204,6 +16204,8 @@ in
 
   libutempter = callPackage ../development/libraries/libutempter { };
 
+  libutp = callPackage ../development/libraries/libutp { };
+
   libunwind = if stdenv.isDarwin
     then darwin.libunwind
     else callPackage ../development/libraries/libunwind { };
