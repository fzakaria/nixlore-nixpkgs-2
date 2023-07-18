From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] linux_rt_5_4: remove now-applied patch
Date: Tue, 18 Jul 2023 10:25:47 +0000
Message-ID: <244144.patch.0554accfcbc7@nixpkgs.nixlore.dev>
In-Reply-To: <244144@nixpkgs.nixlore.dev>
References: <244144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244144/commits/0554accfcbc75ab4cde92f9e0aa2fe16ddced41e
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/226948220/

(cherry picked from commit 4a4636b54448fbee76cc6cdfe96d429495f92928)
---
 pkgs/top-level/linux-kernels.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 82ed7bcb16c4..b42d214324c7 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -127,7 +127,6 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
-        kernelPatches.CVE-2023-32233
       ];
     };
 
