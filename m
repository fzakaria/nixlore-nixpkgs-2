From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.21-13388-4a86638ce -> 0.0.21-13393-3002e592c
Date: Sun, 03 Apr 2022 16:38:15 +0000
Message-ID: <167050.patch.d0a672faea5b@nixpkgs.nixlore.dev>
In-Reply-To: <167050@nixpkgs.nixlore.dev>
References: <167050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167050/commits/d0a672faea5bb90d541550a1511dade3b99109f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/rpcs3/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/emulators/rpcs3/default.nix b/pkgs/applications/emulators/rpcs3/default.nix
index ee85b71cf8a4..ac1b7dbcab34 100644
--- a/pkgs/applications/emulators/rpcs3/default.nix
+++ b/pkgs/applications/emulators/rpcs3/default.nix
@@ -9,10 +9,10 @@
 
 let
   # Keep these separate so the update script can regex them
-  rpcs3GitVersion = "13388-4a86638ce";
-  rpcs3Version = "0.0.21-13388-4a86638ce";
-  rpcs3Revision = "4a86638ce898e3bd68ade8e7ba794253782ea411";
-  rpcs3Sha256 = "0bc1n0jy4a869mn1g5i008vb5m2a6qfhyf7lw0d0jiljgsppiys1";
+  rpcs3GitVersion = "13393-3002e592c";
+  rpcs3Version = "0.0.21-13393-3002e592c";
+  rpcs3Revision = "3002e592c367c9414fafc3df6cefddcaab32cf71";
+  rpcs3Sha256 = "01nxjvmhxlwrjz8w8nvpw07n75iyz1lm0kkcyvavvgrphzyl6w4a";
 
   ittapi = fetchFromGitHub {
     owner = "intel";
