From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] linux_xanmod_latest: 5.19.0-xanmod1 -> 5.19.0-xanmod2
Date: Sat, 30 Jul 2022 16:18:08 +0000
Message-ID: <183994.patch.bd22b4c9786b@nixpkgs.nixlore.dev>
In-Reply-To: <183994@nixpkgs.nixlore.dev>
References: <183994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183994/commits/bd22b4c9786bd1bcf4f7e91f40d31743cc15d8c4
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 4ec63a2872f5..1c175b9f237b 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -9,7 +9,8 @@ let
 
   edgeVariant = {
     version = "5.19.0";
-    hash = "sha256-cudv8Bf58VceZ+zet5XBrTwq0GzYBWX3Od6dtsc5GKU=";
+    suffix = "xanmod2";
+    hash = "sha256-PJY80r5jciVJwB1S82zhii+nplb+D+V7btNq/pVS/NI=";
   };
 
   ttVariant = {
