From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nvidia_x11_beta: 455.23.04 -> nvidia_x11
Date: Fri, 18 Sep 2020 01:47:11 +0000
Message-ID: <98191.patch.3c92aba319e4@nixpkgs.nixlore.dev>
In-Reply-To: <98191@nixpkgs.nixlore.dev>
References: <98191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98191/commits/3c92aba319e43e3495714c570d728d587c20b017
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 2505d8ab2870..75ce13da0d35 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -30,12 +30,7 @@ rec {
     else legacy_390;
 
   # No active beta right now
-  beta = generic {
-    version = "455.23.04";
-    sha256_64bit = "0rvbb9s4ijb0gyiscd93chbgim4lqmy4ksfy15b4abf078qk7q4g";
-    settingsSha256 = "0l0lkmnm05gf5020qnjlhg11flh0kz79ak5ivzgya9fybjaixrc4";
-    persistencedSha256 = "005dnxgqvari158xmh9ha58mlyz3ljzg4pbbiczib0ry73p6dimn";
-  };
+  beta = stable;
 
   # Vulkan developer beta driver
   vulkan_beta = generic {
