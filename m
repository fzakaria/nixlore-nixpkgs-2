From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linux_xanmod: set to 500Hz
Date: Sat, 26 Jun 2021 15:58:01 +0000
Message-ID: <128218.patch.ff3154a4ca93@nixpkgs.nixlore.dev>
In-Reply-To: <128218@nixpkgs.nixlore.dev>
References: <128218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128218/commits/ff3154a4ca937840dd238b85090854a4e0017372
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4788060b46c090184520dbb936ac6bf45f21acfd)
---
 pkgs/os-specific/linux/kernel/linux-xanmod.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/linux-xanmod.nix b/pkgs/os-specific/linux/kernel/linux-xanmod.nix
index b886503c29d5..7dcc8343dd0b 100644
--- a/pkgs/os-specific/linux/kernel/linux-xanmod.nix
+++ b/pkgs/os-specific/linux/kernel/linux-xanmod.nix
@@ -19,6 +19,7 @@ buildLinux (args // rec {
     PREEMPT = lib.mkForce yes;
     PREEMPT_VOLUNTARY = lib.mkForce no;
     NO_HZ_FULL = yes;
+    HZ_500 = yes;
   };
 
   extraMeta = {
