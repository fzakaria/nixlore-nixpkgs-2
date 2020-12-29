From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixUnstable: pre20201201_5a6ddb3 -> pre20201228_abbf9df
Date: Tue, 29 Dec 2020 21:32:42 +0000
Message-ID: <107909.patch.eb7964e66e4d@nixpkgs.nixlore.dev>
In-Reply-To: <107909@nixpkgs.nixlore.dev>
References: <107909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107909/commits/eb7964e66e4d595d9e46445998b9caf0bb2d7f8c
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index bfc67ccac632..dd609bb69465 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -199,13 +199,13 @@ in rec {
 
   nixUnstable = lib.lowPrio (callPackage common rec {
     name = "nix-2.4${suffix}";
-    suffix = "pre20201201_5a6ddb3";
+    suffix = "pre20201228_abbf9df";
 
     src = fetchFromGitHub {
       owner = "NixOS";
       repo = "nix";
-      rev = "5a6ddb3de14a1684af6c793d663764d093fa7846";
-      sha256 = "0qhd3nxvqzszzsfvh89xhd239ycqb0kq2n0bzh9br78pcb60vj3g";
+      rev = "abbf9df7b1c4219d5a6d3234d9149204208be7de";
+      sha256 = "1bsdmy98j7hmp9r28plfx0745g69m1pcmrrzcby7r8wk0fpscvq1";
     };
 
     inherit storeDir stateDir confDir boehmgc;
