From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.26-14684-8652b7d35 -> 0.0.26-14702-cfb788941
Date: Thu, 09 Feb 2023 21:48:39 +0000
Message-ID: <215579.patch.b30dd1b8b5ab@nixpkgs.nixlore.dev>
In-Reply-To: <215579@nixpkgs.nixlore.dev>
References: <215579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215579/commits/b30dd1b8b5ab52b7aac49b8f394a1c5d6ed04fc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/rpcs3/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/emulators/rpcs3/default.nix b/pkgs/applications/emulators/rpcs3/default.nix
index d3d5f1e11f5f..41d82a120499 100644
--- a/pkgs/applications/emulators/rpcs3/default.nix
+++ b/pkgs/applications/emulators/rpcs3/default.nix
@@ -9,10 +9,10 @@
 
 let
   # Keep these separate so the update script can regex them
-  rpcs3GitVersion = "14684-8652b7d35";
-  rpcs3Version = "0.0.26-14684-8652b7d35";
-  rpcs3Revision = "8652b7d358fe975242dd2c51c91fd2968e6bcb82";
-  rpcs3Sha256 = "08cd082cih9pcppipkhid1x1s7bq4grsz0zfa1rlxkzw3lajxnrf";
+  rpcs3GitVersion = "14702-cfb788941";
+  rpcs3Version = "0.0.26-14702-cfb788941";
+  rpcs3Revision = "cfb788941ce73ebf41060baf0867861dd6bd3e13";
+  rpcs3Sha256 = "0kwd3x043x3gsqlax3jcb5g1w2v7v7gghmqgbrn3vimcc47x62vn";
 
   ittapi = fetchFromGitHub {
     owner = "intel";
