From: "SaltyKitkat" <954537646@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linux_xanmod: 5.15.34 -> 5.15.38
Date: Tue, 10 May 2022 15:56:59 +0000
Message-ID: <172353.patch.fee750d201cf@nixpkgs.nixlore.dev>
In-Reply-To: <172353@nixpkgs.nixlore.dev>
References: <172353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172353/commits/fee750d201cf5a4146c4ab316b577451f54b80d9
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 3d38c46e32d3..d674cd78e01e 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -2,9 +2,9 @@
 
 let
   stableVariant = {
-    version = "5.15.34";
+    version = "5.15.38";
     suffix = "xanmod1";
-    hash = "sha256-sfrcaFhrdvupygXvajGyl6ruuBu+vFsAKjLyINyV3pw=";
+    hash = "sha256-Cls0Qo4QAhFkHXNcd2yuqLU1ylFjwyOpyKJ48I5Ijm0=";
   };
 
   edgeVariant = {
