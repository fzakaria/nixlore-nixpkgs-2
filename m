From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod: 6.1.31 -> 6.1.35
Date: Mon, 26 Jun 2023 17:52:28 +0000
Message-ID: <239975.patch.078eee3eb6ee@nixpkgs.nixlore.dev>
In-Reply-To: <239975@nixpkgs.nixlore.dev>
References: <239975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239975/commits/078eee3eb6eec527032727140340520f3a922ca0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 986c78a3819e020c139ca4e11bfd29ecd61a7318)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 77242e996c34..4243db2121a8 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -3,8 +3,8 @@
 let
   # These names are how they are designated in https://xanmod.org.
   ltsVariant = {
-    version = "6.1.31";
-    hash = "sha256-quYsp6h7IV6gUT0e55FeBlS8rH9OGrqdbM1XSIYNRV4=";
+    version = "6.1.35";
+    hash = "sha256-CfrM2CNaGUTfkVteudL8xnAuCdZJxD5pUEC1YW9LiuU=";
     variant = "lts";
   };
 
