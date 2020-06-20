From: "Yorick" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] common/cpu/intel/kaby-lake: fix kernelParams -> boot.kernelParams
Date: Sat, 20 Jun 2020 11:11:18 +0000
Message-ID: <91160.patch.dd576672e724@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/dd576672e724312e3f5af6d3dc92efa8f73b479f
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 common/cpu/intel/kaby-lake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/common/cpu/intel/kaby-lake/default.nix b/common/cpu/intel/kaby-lake/default.nix
index 2046cd96fb38..e6a2d1ce8e6e 100644
--- a/common/cpu/intel/kaby-lake/default.nix
+++ b/common/cpu/intel/kaby-lake/default.nix
@@ -1,7 +1,7 @@
 {
   imports = [ ../. ];
 
-  kernelParams = [
+  boot.kernelParams = [
     "i915.enable_fbc=1"
     "i915.enable_psr=2"
   ];
