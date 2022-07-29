From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peach: 0.9.8 -> 1.0.0
Date: Fri, 29 Jul 2022 16:08:48 +0000
Message-ID: <183719.patch.fa9851e859c7@nixpkgs.nixlore.dev>
In-Reply-To: <183719@nixpkgs.nixlore.dev>
References: <183719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183719/commits/fa9851e859c795010fef297fabca0f1fec7bed73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/peach/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/peach/default.nix b/pkgs/servers/peach/default.nix
index 59d5a6c2f60d..a64608d8f597 100644
--- a/pkgs/servers/peach/default.nix
+++ b/pkgs/servers/peach/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "peach";
-  version = "0.9.8";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "peachdocs";
     repo = "peach";
     rev = "v${version}";
-    sha256 = "1pzk3sah39hz8n1kswxl35djh6wm0qcfcwrbfi50nd4k3bdgz7xl";
+    sha256 = "sha256-ctRE7aF3Qj+fI/m0CuLA6x7E+mY6s1+UfBJI5YFea4g=";
   };
 
-  vendorSha256 = "0f215hd5a9d4fyvdirp2j14ghap5vwv12i28jmzm6wxjihj8nn1g";
+  vendorSha256 = "sha256-T/KLiSK6bxXGkmVJ5aGrfHTUfLs/ElGyWSoCL5kb/KU=";
 
   meta = with lib; {
     description = "Web server for multi-language, real-time synchronization and searchable documentation";
