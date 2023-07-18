From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] linux_rt_5_10: also drop now-obsolete CVE-2023-32233 patch
Date: Tue, 18 Jul 2023 10:25:50 +0000
Message-ID: <244144.patch.5f4e5235e296@nixpkgs.nixlore.dev>
In-Reply-To: <244144@nixpkgs.nixlore.dev>
References: <244144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244144/commits/5f4e5235e2965ae9fd8a27f764fc4c70eb4da469
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this was already done on master, but never backported.
---
 pkgs/top-level/linux-kernels.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index b42d214324c7..ccfe34f9c509 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -142,7 +142,6 @@ in {
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
         kernelPatches.export-rt-sched-migrate
-        kernelPatches.CVE-2023-32233
       ];
     };
 
