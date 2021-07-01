From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linux_ck: removed broken from extraMeta
Date: Thu, 01 Jul 2021 16:18:20 +0000
Message-ID: <128897.patch.72b7cab1e209@nixpkgs.nixlore.dev>
In-Reply-To: <128897@nixpkgs.nixlore.dev>
References: <128897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128897/commits/72b7cab1e209c3c9dfbb6fdd0af1b83074b5af9b
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-ck.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-ck.nix b/pkgs/os-specific/linux/kernel/linux-ck.nix
index 99582cd48d8f..0c34b5a8a879 100644
--- a/pkgs/os-specific/linux/kernel/linux-ck.nix
+++ b/pkgs/os-specific/linux/kernel/linux-ck.nix
@@ -17,6 +17,5 @@ buildLinux (args // rec {
     branch = "5.12-ck1";
     maintainers = with lib.maintainers; [ dan4ik605743 ];
     description = "The Linux-ck kernel and modules with the ck1 patchset featuring MuQSS CPU scheduler";
-    broken = stdenv.isAarch64;
   };
 } // (args.argsOverride or { }))
