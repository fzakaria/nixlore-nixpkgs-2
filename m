From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] linux_xanmod_latest: 5.18.10 -> 5.18.11
Date: Wed, 03 Aug 2022 18:16:56 +0000
Message-ID: <185043.patch.8e8feca52d16@nixpkgs.nixlore.dev>
In-Reply-To: <185043@nixpkgs.nixlore.dev>
References: <185043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185043/commits/8e8feca52d16e0be431219116d8b444e53e93dca
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b0cfccd50a089f86999da9a4773561d5ca73ec55)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 47f2b4947018..6786c02d6158 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -8,9 +8,9 @@ let
   };
 
   edgeVariant = {
-    version = "5.18.10";
+    version = "5.18.11";
     suffix = "xanmod1";
-    hash = "sha256-RtvrJujd854bKf1YPiPavTh9oplpFN9ykr624K17vKE=";
+    hash = "sha256-UPLwaEWhBu1yriCUJu9L/B8yy+1zxnTQzHaKlT507UY=";
   };
 
   xanmodKernelFor = { version, suffix, hash }: buildLinux (args // rec {
