From: "Ben Collins" <collins.ben@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Mention the new boost in the top-level packages and move reference boost17x to point to boost178
Date: Wed, 30 Mar 2022 17:46:51 +0000
Message-ID: <166445.patch.62d294c94dd6@nixpkgs.nixlore.dev>
In-Reply-To: <166445@nixpkgs.nixlore.dev>
References: <166445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166445/commits/62d294c94dd685fa4b8d0f72fd7915e15b4dffca
X-GitHub-Login: TheBenCollins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9084c175703d..91680196660b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16376,11 +16376,12 @@ with pkgs;
     boost174
     boost175
     boost177
+    boost178
   ;
 
   boost15x = boost159;
   boost16x = boost169;
-  boost17x = boost177;
+  boost17x = boost178;
   boost = boost17x;
 
   boost_process = callPackage ../development/libraries/boost-process { };
