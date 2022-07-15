From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.21-13388-4a86638ce -> 0.0.23-13925-73ed657e0
Date: Fri, 15 Jul 2022 19:18:41 +0000
Message-ID: <181627.patch.8e257d2801e3@nixpkgs.nixlore.dev>
In-Reply-To: <181627@nixpkgs.nixlore.dev>
References: <181627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181627/commits/8e257d2801e3e656f7e6c3071306c12370be5ec0
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/rpcs3/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/emulators/rpcs3/default.nix b/pkgs/applications/emulators/rpcs3/default.nix
index ee85b71cf8a4..b90156694f0b 100644
--- a/pkgs/applications/emulators/rpcs3/default.nix
+++ b/pkgs/applications/emulators/rpcs3/default.nix
@@ -9,10 +9,10 @@
 
 let
   # Keep these separate so the update script can regex them
-  rpcs3GitVersion = "13388-4a86638ce";
-  rpcs3Version = "0.0.21-13388-4a86638ce";
-  rpcs3Revision = "4a86638ce898e3bd68ade8e7ba794253782ea411";
-  rpcs3Sha256 = "0bc1n0jy4a869mn1g5i008vb5m2a6qfhyf7lw0d0jiljgsppiys1";
+  rpcs3GitVersion = "13925-73ed657e0";
+  rpcs3Version = "0.0.23-13925-73ed657e0";
+  rpcs3Revision = "73ed657e00bd43c41d17bc0990c9f83c456b8a28";
+  rpcs3Sha256 = "0qnsz82b9shyj711fklig8s93f0w08jz9ybnnwzhww1a926anxwd";
 
   ittapi = fetchFromGitHub {
     owner = "intel";
