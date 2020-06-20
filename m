From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] intel: videoDrivers: intel -> modesetting (#57)
Date: Sat, 20 Jun 2020 11:11:51 +0000
Message-ID: <91160.patch.d534770be7f6@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/d534770be7f699b3332ef09bd043745a38d115ad
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 common/cpu/intel/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/common/cpu/intel/default.nix b/common/cpu/intel/default.nix
index 84997f18f02f..78c824e70e9d 100644
--- a/common/cpu/intel/default.nix
+++ b/common/cpu/intel/default.nix
@@ -2,8 +2,7 @@
 
 {
   hardware.cpu.intel.updateMicrocode = lib.mkDefault true;
-  services.xserver.videoDrivers = [ "intel" ];
-
+  
   hardware.opengl.extraPackages = with pkgs; [
     vaapiIntel
     vaapiVdpau
