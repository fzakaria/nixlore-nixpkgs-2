From: "Daniel Hancock" <dhancock@camelot.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] linux_xanmod_latest: 6.1.13 -> 6.1.14
Date: Thu, 30 Mar 2023 07:49:52 +0000
Message-ID: <223877.patch.ca448ec89d53@nixpkgs.nixlore.dev>
In-Reply-To: <223877@nixpkgs.nixlore.dev>
References: <223877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223877/commits/ca448ec89d5320f67e7e8533e6870a2a72a622c2
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9796cbfe140d00504d7f8ee42a2b19132967608c)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index d6fb51335313..1e3cf83df2ba 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -9,8 +9,8 @@ let
   };
 
   mainVariant = {
-    version = "6.1.13";
-    hash = "sha256-H3bEKPzwqpeDWlsj3ciP5D8NXVBvi+oKisWXveHnjLQ=";
+    version = "6.1.14";
+    hash = "sha256-4Gx+kz4YfwooCfb/1l1PZLMLk36WwC2WocBTGmAYD+M=";
     variant = "main";
   };
 
