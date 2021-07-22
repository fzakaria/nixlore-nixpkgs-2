From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zen-kernels: 5.12.14 -> 5.12.19
Date: Thu, 22 Jul 2021 07:06:39 +0000
Message-ID: <131034.patch.bef05900982f@nixpkgs.nixlore.dev>
In-Reply-To: <131034@nixpkgs.nixlore.dev>
References: <131034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131034/commits/bef05900982f83ca28987f96575f3a6244e146f2
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes CVE-2021-33909
---
 pkgs/os-specific/linux/kernel/linux-zen.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-zen.nix b/pkgs/os-specific/linux/kernel/linux-zen.nix
index f646e380ac3e..609c63999e3f 100644
--- a/pkgs/os-specific/linux/kernel/linux-zen.nix
+++ b/pkgs/os-specific/linux/kernel/linux-zen.nix
@@ -1,7 +1,7 @@
 { lib, fetchFromGitHub, buildLinux, ... } @ args:
 
 let
-  version = "5.12.14";
+  version = "5.12.19";
   suffix = "zen1";
 in
 
@@ -14,7 +14,7 @@ buildLinux (args // {
     owner = "zen-kernel";
     repo = "zen-kernel";
     rev = "v${version}-${suffix}";
-    sha256 = "sha256-xmU2HNigSMb+xGkQ9XShBKfRxVHPHsz88JoTI2KsShQ=";
+    sha256 = "sha256-LXemjGelTlEVGjYqL0DOzRcy/o7bMfN3FdIMVyjq8j8=";
   };
 
   extraMeta = {
