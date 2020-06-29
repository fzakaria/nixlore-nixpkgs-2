From: "cidkid" <cidkidnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] linux_testing_bcachefs: update to latest for some fixes
Date: Mon, 29 Jun 2020 07:06:31 +0000
Message-ID: <91749.patch.8533dc7f34e7@nixpkgs.nixlore.dev>
In-Reply-To: <91749@nixpkgs.nixlore.dev>
References: <91749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91749/commits/8533dc7f34e7f12408c6c5bfee1ceec7800a24ba
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
index d985dc4f213c..ec4dff980432 100644
--- a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
+++ b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
@@ -7,8 +7,8 @@ buildLinux (args // {
   src = fetchFromGitHub {
     owner = "koverstreet";
     repo = "bcachefs";
-    rev = "b1708f0191fcad1b7afa47dd6a7c6b1104c4639d";
-    sha256 = "1fnyyl41fy96pn9hh65qp53jmdvygbjl2qwcvbslb5565mpm5875";
+    rev = "9f34144308fcabb5dcf718406a8c90795e6fd481";
+    sha256 = "0z1aqallj3v20w09gjd2c9hf9kin6a8gnnwpkm37abvaddjh3kf6";
   };
 
   extraConfig = "BCACHEFS_FS y";
