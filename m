From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_6_0_hardened: Add to all-packages.nix
Date: Sun, 11 Dec 2022 16:11:49 +0000
Message-ID: <205642.patch.bc735543acf4@nixpkgs.nixlore.dev>
In-Reply-To: <205642@nixpkgs.nixlore.dev>
References: <205642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205642/commits/bc735543acf44ddad6dc2c988873c90682b59149
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8cd5ce1a4ea..03deb1d65e19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25452,6 +25452,8 @@ with pkgs;
   linux_5_10_hardened = linuxKernel.kernels.linux_5_10_hardened;
   linuxPackages_5_15_hardened = linuxKernel.packages.linux_5_15_hardened;
   linux_5_15_hardened = linuxKernel.kernels.linux_5_15_hardened;
+  linuxPackages_6_0_hardened = linuxKernel.packages.linux_6_0_hardened;
+  linux_6_0_hardened = linuxKernel.kernels.linux_6_0_hardened;
 
   # Hardkernel (Odroid) kernels.
   linuxPackages_hardkernel_latest = linuxKernel.packageAliases.linux_hardkernel_latest;
