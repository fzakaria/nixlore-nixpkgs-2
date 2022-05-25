From: "Hyzual" <hyzual@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goss: 0.3.16 -> 0.3.18
Date: Wed, 25 May 2022 15:02:06 +0000
Message-ID: <174527.patch.40c107a1b3f8@nixpkgs.nixlore.dev>
In-Reply-To: <174527@nixpkgs.nixlore.dev>
References: <174527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174527/commits/40c107a1b3f8da34271fd2ba090422d39454e4e9
X-GitHub-Login: Hyzual
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/aelsabbahy/goss/releases/tag/v0.3.18
---
 pkgs/tools/misc/goss/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/goss/default.nix b/pkgs/tools/misc/goss/default.nix
index c4396bfae9fb..79d3cf377d73 100644
--- a/pkgs/tools/misc/goss/default.nix
+++ b/pkgs/tools/misc/goss/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "goss";
-  version = "0.3.16";
+  version = "0.3.18";
 
   src = fetchFromGitHub {
     owner = "aelsabbahy";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1m5w5vwmc9knvaihk61848rlq7qgdyylzpcwi64z84rkw8qdnj6p";
+    sha256 = "01ssc7rnnwpyhjv96qy8drsskghbfpyxpsahk8s62lh8pxygynhv";
   };
 
-  vendorSha256 = "1lyqjkwj8hybj5swyrv6357hs8sxmf4wim0c8yhfb9mv7fsxhrv7";
+  vendorSha256 = "sha256-zlQMVn4w6syYmntxpeiIc1UTbFrIJzOMg0RVDCICTM8=";
 
   CGO_ENABLED = 0;
   ldflags = [
