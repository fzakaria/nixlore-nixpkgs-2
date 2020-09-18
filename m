From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nvidia_x11_beta: stable -> 455.23.04
Date: Fri, 18 Sep 2020 01:47:08 +0000
Message-ID: <98191.patch.7a00fdf5cf26@nixpkgs.nixlore.dev>
In-Reply-To: <98191@nixpkgs.nixlore.dev>
References: <98191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98191/commits/7a00fdf5cf269909f33af6dc3cc230f4557af42d
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 7c37fcf231fc..c963a93b46c3 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -30,7 +30,12 @@ rec {
     else legacy_390;
 
   # No active beta right now
-  beta = stable;
+  beta = generic {
+    version = "455.23.04";
+    sha256_64bit = "0rvbb9s4ijb0gyiscd93chbgim4lqmy4ksfy15b4abf078qk7q4g";
+    settingsSha256 = "0l0lkmnm05gf5020qnjlhg11flh0kz79ak5ivzgya9fybjaixrc4";
+    persistencedSha256 = "005dnxgqvari158xmh9ha58mlyz3ljzg4pbbiczib0ry73p6dimn";
+  };
 
   # Vulkan developer beta driver
   vulkan_beta = generic {
