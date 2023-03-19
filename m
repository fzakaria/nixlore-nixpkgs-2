From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_rt_latest: linux_rt_5_10 -> linux_rt_5_15
Date: Sun, 19 Mar 2023 22:01:02 +0000
Message-ID: <222094.patch.29c10d418658@nixpkgs.nixlore.dev>
In-Reply-To: <222094@nixpkgs.nixlore.dev>
References: <222094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222094/commits/29c10d418658de5385e6f70f9f8ceef6eeb441a1
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/linux-kernels.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 14767d88c1f3..f5f2fd712d5a 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -620,7 +620,7 @@ in {
     linux_latest = packages.linux_6_2;
     linux_mptcp = packages.linux_mptcp_95;
     linux_rt_default = packages.linux_rt_5_4;
-    linux_rt_latest = packages.linux_rt_5_10;
+    linux_rt_latest = packages.linux_rt_5_15;
     linux_hardkernel_latest = packages.hardkernel_4_14;
   };
 
