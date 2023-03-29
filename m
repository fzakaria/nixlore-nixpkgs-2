From: "Daniel Hancock" <dhancock@camelot.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod: 6.1.16 -> 6.1.20
Date: Wed, 29 Mar 2023 10:35:15 +0000
Message-ID: <223725.patch.bfd78ebe3183@nixpkgs.nixlore.dev>
In-Reply-To: <223725@nixpkgs.nixlore.dev>
References: <223725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223725/commits/bfd78ebe3183922ecad2c9fd7d3ee5778edfc431
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8395b127678d1a5b16d916549f98e2476650344)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index efc4051281e3..bfb817b91967 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -3,8 +3,8 @@
 let
   # These names are how they are designated in https://xanmod.org.
   ltsVariant = {
-    version = "6.1.16";
-    hash = "sha256-w44mynSAcxx9jpTfj/3LiB2eZKzOBzH2rBKzvXqKQJU=";
+    version = "6.1.20";
+    hash = "sha256-ni3AsoiDh/MZBhB0dQKFwcPnKSFvw8nhaX/09QCSQd8=";
     variant = "lts";
   };
 
