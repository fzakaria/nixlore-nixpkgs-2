From: "Sebastian Hasler" <sebastian.hasler@sec.uni-stuttgart.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtctl: 0.53.0 -> 0.54.0
Date: Tue, 05 Jul 2022 17:22:11 +0000
Message-ID: <180261.patch.ccab3f413c8a@nixpkgs.nixlore.dev>
In-Reply-To: <180261@nixpkgs.nixlore.dev>
References: <180261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180261/commits/ccab3f413c8a083f1776c68fb8f3f959fba17c49
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/kubevirt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/virtualization/kubevirt/default.nix b/pkgs/tools/virtualization/kubevirt/default.nix
index 7378a6b6655a..b69924cac4a0 100644
--- a/pkgs/tools/virtualization/kubevirt/default.nix
+++ b/pkgs/tools/virtualization/kubevirt/default.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "kubevirt";
-  version = "0.53.0";
+  version = "0.54.0";
 
   src = fetchFromGitHub {
     owner = "kubevirt";
     repo = "kubevirt";
     rev = "v${version}";
-    sha256 = "11581mp4fjqmpy3zn9mjq651ijsxmffz9vpvbn4b5gcs9xzgr1fw";
+    sha256 = "sha256-MNNseahFXLH9ImViI6542bTwZW4ZXpFMJUz8NMRP/uU";
   };
 
   vendorSha256 = null;
