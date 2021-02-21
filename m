From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] linuxPackages.bpftrace: 0.11.0 -> 0.11.4
Date: Sun, 21 Feb 2021 06:05:15 +0000
Message-ID: <113879.patch.fb034ba2eb2e@nixpkgs.nixlore.dev>
In-Reply-To: <113879@nixpkgs.nixlore.dev>
References: <113879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113879/commits/fb034ba2eb2e98831594108ecc333f76dbc57685
X-GitHub-Login: rpgwaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6b882ee0eb78db08ea82f57e91bd17fea2c45da3)
---
 pkgs/os-specific/linux/bpftrace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/bpftrace/default.nix b/pkgs/os-specific/linux/bpftrace/default.nix
index fc7c8ecba2da..9fbeda708e05 100644
--- a/pkgs/os-specific/linux/bpftrace/default.nix
+++ b/pkgs/os-specific/linux/bpftrace/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bpftrace";
-  version = "0.11.0";
+  version = "0.11.4";
 
   src = fetchFromGitHub {
     owner  = "iovisor";
     repo   = "bpftrace";
     rev    = "refs/tags/v${version}";
-    sha256 = "02f2r731yj3fdc8341id1ksk4dma9rwm2765n2xgx2ldrrz5823y";
+    sha256 = "0y4qgm2cpccrsm20rnh92hqplddqsc5q5zhw9nqn2igm3h9i0z7h";
   };
 
   enableParallelBuilding = true;
