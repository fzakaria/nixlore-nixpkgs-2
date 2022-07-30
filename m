From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] linux_xanmod_latest: 5.18.15 -> 5.19.0
Date: Sat, 30 Jul 2022 16:18:07 +0000
Message-ID: <183994.patch.244953f7895c@nixpkgs.nixlore.dev>
In-Reply-To: <183994@nixpkgs.nixlore.dev>
References: <183994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183994/commits/244953f7895c0f40ba4ec8e4feb9bb808f5686cd
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 63bf41593ef6..4ec63a2872f5 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -8,8 +8,8 @@ let
   };
 
   edgeVariant = {
-    version = "5.18.15";
-    hash = "sha256-1h5S6ox6v44CK1pSm42HHXHqR7Y0GM+JdcgNC/w5TB4=";
+    version = "5.19.0";
+    hash = "sha256-cudv8Bf58VceZ+zet5XBrTwq0GzYBWX3Od6dtsc5GKU=";
   };
 
   ttVariant = {
