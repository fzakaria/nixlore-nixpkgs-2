From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: rely on upstream for default governor
Date: Sat, 03 Jul 2021 06:40:21 +0000
Message-ID: <129084.patch.65500ce9e932@nixpkgs.nixlore.dev>
In-Reply-To: <129084@nixpkgs.nixlore.dev>
References: <129084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129084/commits/65500ce9e932a4717a1616ed832a908203bf0d9e
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 26bb9f82063b..fc451985e1ce 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -58,7 +58,6 @@ let
       X86_INTEL_LPSS                   = yes;
       X86_INTEL_PSTATE                 = yes;
       INTEL_IDLE                       = yes;
-      CPU_FREQ_DEFAULT_GOV_PERFORMANCE = yes;
       CPU_FREQ_GOV_SCHEDUTIL           = whenAtLeast "4.9" yes;
       PM_WAKELOCKS                     = yes;
       # Power-capping framework and support for INTEL RAPL
