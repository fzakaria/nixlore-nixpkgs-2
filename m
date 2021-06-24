From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linux_xanmod: set to 500Hz
Date: Thu, 24 Jun 2021 11:10:48 +0000
Message-ID: <128007.patch.4788060b46c0@nixpkgs.nixlore.dev>
In-Reply-To: <128007@nixpkgs.nixlore.dev>
References: <128007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128007/commits/4788060b46c090184520dbb936ac6bf45f21acfd
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-xanmod.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/linux-xanmod.nix b/pkgs/os-specific/linux/kernel/linux-xanmod.nix
index 4224255235a4..17e440f5bc66 100644
--- a/pkgs/os-specific/linux/kernel/linux-xanmod.nix
+++ b/pkgs/os-specific/linux/kernel/linux-xanmod.nix
@@ -19,6 +19,7 @@ buildLinux (args // rec {
     PREEMPT = lib.mkForce yes;
     PREEMPT_VOLUNTARY = lib.mkForce no;
     NO_HZ_FULL = yes;
+    HZ_500 = yes;
   };
 
   extraMeta = {
