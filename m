From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] linux_rpi: 2023-01-06-5.15.84 -> 20230105-5.15.84
Date: Mon, 02 May 2022 19:56:58 +0000
Message-ID: <171308.patch.5375d1239ebc@nixpkgs.nixlore.dev>
In-Reply-To: <171308@nixpkgs.nixlore.dev>
References: <171308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171308/commits/5375d1239ebccc50d945216acdcfc09ec7e79cea
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-rpi.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
index 60c40ba784e1..f6ec258b0dea 100644
--- a/pkgs/os-specific/linux/kernel/linux-rpi.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rpi.nix
@@ -11,9 +11,9 @@ let
   #   https://github.com/raspberrypi/firmware/blob/{{raspberrypifw->src->rev}}/extra/git_hash
   verinfo = {
     modDirVersion = "5.15.84";
-    version = "2023-01-06";
-    rev = "refs/tags/1.20230106";
-    hash = "sha512-6Dcpo81JBvc8NOv1nvO8JwjUgOOviRgHmXLLcGpE/pI2lEOcSeDRlB/FZtflzXTGilapvmwOSx5NxQfAmysHqQ==";
+    version = "20230105";
+    rev = "355bbe0f8114dcedd8ef5d9989a5c0f07301db9e";
+    hash = "sha256-Rs9cXYDCIXFRLcgmz+PLVloGYXUaNmyUVsCy2BW5R6k=";
   };
 in
 lib.overrideDerivation (buildLinux (args // {
