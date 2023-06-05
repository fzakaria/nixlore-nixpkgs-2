From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kibana: nodejs_16 -> nodejs_18
Date: Mon, 05 Jun 2023 17:11:16 +0000
Message-ID: <236117.patch.2277ceb801bf@nixpkgs.nixlore.dev>
In-Reply-To: <236117@nixpkgs.nixlore.dev>
References: <236117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236117/commits/2277ceb801bf026745a5237ac19205b48820011e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1750b54f451..69e6b22c9a81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9134,7 +9134,7 @@ with pkgs;
   kluctl = callPackage ../applications/networking/cluster/kluctl { };
 
   kibana7 = callPackage ../development/tools/misc/kibana/7.x.nix {
-    nodejs = nodejs_16;
+    nodejs = nodejs_18;
   };
   kibana = kibana7;
 
