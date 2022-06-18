From: "Cassandra Comar" <cassandra@ditto.live>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] update to 5.15.54
Date: Sat, 18 Jun 2022 16:34:50 +0000
Message-ID: <178165.patch.2922e8dcf843@nixpkgs.nixlore.dev>
In-Reply-To: <178165@nixpkgs.nixlore.dev>
References: <178165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178165/commits/2922e8dcf843958f5392ca576c430bbf8e648509
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 38de125a53a1..930e7b06e2c3 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -8,9 +8,9 @@ let
   };
 
   ttVariant = {
-    version = "5.15.47";
+    version = "5.15.54";
     suffix = "xanmod1-tt";
-    hash = "sha256-/0cfH59Oe62cF92tNNXfKKFnPztY4hjiVbvCth59HJU=";
+    hash = "sha256-4ck9PAFuIt/TxA/U+moGlVfCudJnzSuAw7ooFG3OJis=";
   };
 
   edgeVariant = {
