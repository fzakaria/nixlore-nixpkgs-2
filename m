From: =?utf-8?q?=E5=8C=97=E9=9B=81_Cryolitia?= <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] apply tpm_crub-patch to linux_6.5
Date: Sun, 20 Aug 2023 19:38:40 +0000
Message-ID: <250405.patch.40f4d76af017@nixpkgs.nixlore.dev>
In-Reply-To: <250405@nixpkgs.nixlore.dev>
References: <250405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250405/commits/40f4d76af017dc2d7bcaed330a321d2427f36982
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/linux-kernels.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a1175e0bc855..d014d09c389d 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -188,6 +188,7 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
+        kernelPatches.tpm-crb-v3
       ];
     };
 
