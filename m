From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] linux_rt_5_10: drop merged patch
Date: Tue, 06 Jun 2023 15:40:09 +0000
Message-ID: <236296.patch.54dc023f7ba5@nixpkgs.nixlore.dev>
In-Reply-To: <236296@nixpkgs.nixlore.dev>
References: <236296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236296/commits/54dc023f7ba5999cc4e494744e7bd64a9e1c71b2
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/linux-kernels.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 4c0d727f5a17..8321fe79251e 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -146,7 +146,6 @@ in {
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
         kernelPatches.export-rt-sched-migrate
-        kernelPatches.CVE-2023-32233
       ];
     };
 
