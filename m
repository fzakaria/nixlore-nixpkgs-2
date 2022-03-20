From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] go_1_{17,18}: add mips64 as platform
Date: Sun, 20 Mar 2022 20:53:54 +0000
Message-ID: <165020.patch.9f4ef900aa1e@nixpkgs.nixlore.dev>
In-Reply-To: <165020@nixpkgs.nixlore.dev>
References: <165020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165020/commits/9f4ef900aa1e6bdcb929f83d2a93819f1df04cdf
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.17.nix | 1 +
 pkgs/development/compilers/go/1.18.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
index 69537dc899e8..a3338c1287a2 100644
--- a/pkgs/development/compilers/go/1.17.nix
+++ b/pkgs/development/compilers/go/1.17.nix
@@ -46,6 +46,7 @@ let
     "s390x" = "s390x";
     "powerpc64le" = "ppc64le";
     "mips64el" = "mips64le";
+    "mips64" = "mips64";
   }.${platform.parsed.cpu.name} or (throw "Unsupported system: ${platform.parsed.cpu.name}");
 
   # We need a target compiler which is still runnable at build time,
diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
index a4cb013d94f2..24a624d86cde 100644
--- a/pkgs/development/compilers/go/1.18.nix
+++ b/pkgs/development/compilers/go/1.18.nix
@@ -46,6 +46,7 @@ let
     "s390x" = "s390x";
     "powerpc64le" = "ppc64le";
     "mips64el" = "mips64le";
+    "mips64" = "mips64";
   }.${platform.parsed.cpu.name} or (throw "Unsupported system: ${platform.parsed.cpu.name}");
 
   # We need a target compiler which is still runnable at build time,
