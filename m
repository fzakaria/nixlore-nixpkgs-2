From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kthxbye: 0.15 -> 0.16
Date: Wed, 18 Jan 2023 21:47:11 +0000
Message-ID: <211455.patch.39d41aeac364@nixpkgs.nixlore.dev>
In-Reply-To: <211455@nixpkgs.nixlore.dev>
References: <211455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211455/commits/39d41aeac3645f2b431dedb75f91ae1630afe391
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/kthxbye.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/kthxbye.nix b/pkgs/servers/monitoring/prometheus/kthxbye.nix
index ab7812081fad..897a58926d34 100644
--- a/pkgs/servers/monitoring/prometheus/kthxbye.nix
+++ b/pkgs/servers/monitoring/prometheus/kthxbye.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "kthxbye";
-  version = "0.15";
+  version = "0.16";
 
   src = fetchFromGitHub rec {
     owner = "prymitive";
     repo = "kthxbye";
     rev = "v${version}";
-    hash = "sha256-N1MzutjzLk9MnE1b7dKRsiS7LL4Nb61+NpmjTBPGohI=";
+    hash = "sha256-B6AgD79q0kA67iC9pIfv8PH8xejx2srpRccdds1GsZo=";
   };
 
-  vendorHash = "sha256-PtINxblqX/wxJyN42mS+hmwMy0lCd6FcQgmBnxTUdcc=";
+  vendorHash = "sha256-BS9+2w18tvrgmPzRMP0XyUlyPAR9AJMLXUd3GYEJr8E=";
 
   buildPhase = ''
     make -j$NIX_BUILD_CORES
