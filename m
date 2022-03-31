From: "Jan Solanti" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] renderdoc: remove jansol from maintainers
Date: Thu, 31 Mar 2022 22:58:28 +0000
Message-ID: <166727.patch.20be9ac02b1c@nixpkgs.nixlore.dev>
In-Reply-To: <166727@nixpkgs.nixlore.dev>
References: <166727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166727/commits/20be9ac02b1c4c8fe0e7695c4ea9863ef0ce7966
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/renderdoc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/renderdoc/default.nix b/pkgs/development/tools/renderdoc/default.nix
index ef2e15b612a5..9910d0cceb56 100644
--- a/pkgs/development/tools/renderdoc/default.nix
+++ b/pkgs/development/tools/renderdoc/default.nix
@@ -96,7 +96,7 @@ mkDerivation rec {
       of any application using Vulkan, D3D11, OpenGL or D3D12 across
       Windows 7 - 10, Linux or Android.
     '';
-    maintainers = [ maintainers.jansol ];
+    maintainers = [];
     platforms = [ "i686-linux" "x86_64-linux" ];
   };
 }
