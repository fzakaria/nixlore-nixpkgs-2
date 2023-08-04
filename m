From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: 1.71.0 -> 1.71.1
Date: Fri, 04 Aug 2023 13:30:13 +0000
Message-ID: <247119.patch.a3b49440043f@nixpkgs.nixlore.dev>
In-Reply-To: <247119@nixpkgs.nixlore.dev>
References: <247119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247119/commits/a3b49440043f0b749aa0d70336369bf377ee6817
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://blog.rust-lang.org/2023/08/03/Rust-1.71.1.html
https://github.com/rust-lang/rust/compare/1.71.0...1.71.1

fixes CVE-2023-38497: https://blog.rust-lang.org/2023/08/03/cve-2023-38497.html
---
 pkgs/development/compilers/rust/1_71.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/rust/1_71.nix b/pkgs/development/compilers/rust/1_71.nix
index 679fff8ef228..75780b55af81 100644
--- a/pkgs/development/compilers/rust/1_71.nix
+++ b/pkgs/development/compilers/rust/1_71.nix
@@ -19,8 +19,8 @@
 } @ args:
 
 import ./default.nix {
-  rustcVersion = "1.71.0";
-  rustcSha256 = "sha256-pmfkq9xViOv+o1w4HjGdhA/7+NLb+3l3FzBXNkIDTJY=";
+  rustcVersion = "1.71.1";
+  rustcSha256 = "sha256-b6kNUNHVKadfbMNJeE3lfX7AuiQZsJvefTNcJb1ORy4=";
 
   llvmSharedForBuild = pkgsBuildBuild.llvmPackages_16.libllvm.override { enableSharedLibraries = true; };
   llvmSharedForHost = pkgsBuildHost.llvmPackages_16.libllvm.override { enableSharedLibraries = true; };
