From: "cidkid" <cidkidnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linux_testing_bcachefs: make bcachefs a built in kernel module
Date: Mon, 29 Jun 2020 07:06:29 +0000
Message-ID: <91749.patch.83bcebe71fdc@nixpkgs.nixlore.dev>
In-Reply-To: <91749@nixpkgs.nixlore.dev>
References: <91749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91749/commits/83bcebe71fdca0654fb1094c630a9d1c3d30ed1f
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
index acb5b3bd0101..d985dc4f213c 100644
--- a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
+++ b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
@@ -11,7 +11,7 @@ buildLinux (args // {
     sha256 = "1fnyyl41fy96pn9hh65qp53jmdvygbjl2qwcvbslb5565mpm5875";
   };
 
-  extraConfig = "BCACHEFS_FS m";
+  extraConfig = "BCACHEFS_FS y";
 
   extraMeta = {
     branch = "master";
