From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia: fix typo in PRIME/nvidiaBusID assertion
Date: Thu, 22 Jun 2023 01:42:08 +0000
Message-ID: <239081.patch.1e687c9b4cc5@nixpkgs.nixlore.dev>
In-Reply-To: <239081@nixpkgs.nixlore.dev>
References: <239081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239081/commits/1e687c9b4cc59ba34adaa237a00d426a2edb00e1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 18aeed351a0728eef89fcd2eb2dd202b39ac71da)
---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 592d11d6476b..e72194653f30 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -265,7 +265,7 @@ in
       {
         assertion = primeEnabled -> pCfg.nvidiaBusId != "" && (pCfg.intelBusId != "" || pCfg.amdgpuBusId != "");
         message = ''
-          When NVIDIA PRIME is enabled, the GPU bus IDs must configured.
+          When NVIDIA PRIME is enabled, the GPU bus IDs must be configured.
         '';
       }
 
