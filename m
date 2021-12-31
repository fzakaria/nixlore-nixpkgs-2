From: "Joshua Fern" <JoshuaFern@Protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Update, Nightly 1730 -> 1737, Canary 2001 -> 2007
Date: Fri, 31 Dec 2021 13:45:18 +0000
Message-ID: <152936.patch.7b870d72e580@nixpkgs.nixlore.dev>
In-Reply-To: <152936@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936/commits/7b870d72e5800f5c4cb9fa2b1c89d20879118d17
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/citra/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
index 27125835c1cb..cc94ebf32364 100644
--- a/pkgs/misc/emulators/citra/default.nix
+++ b/pkgs/misc/emulators/citra/default.nix
@@ -3,26 +3,26 @@ let inherit libsForQt5 fetchFromGitHub;
 in {
   nightly = libsForQt5.callPackage ./base.nix rec {
     pname = "citra-${branch}";
-    version = "1730";
+    version = "1737";
     branchName = branch;
     branchDesc = "A Nintendo 3DS Emulator, this branch contains already reviewed and tested features";
     src = fetchFromGitHub {
       owner = "citra-emu";
       repo = pname;
       rev = "${branch}-${version}";
-      sha256 = "1a678gvl3dy7f7za8aj5g1p4bz62vy2x0whqc99sh1s6q07l91cy";
+      sha256 = "a6SbUiwWkUc8b5Zwi9k0/IDMbzi2Ctc3I3RLnY4JU0c=";
     };
   };
   canary = libsForQt5.callPackage ./base.nix rec {
     pname = "citra-${branch}";
-    version = "2001";
+    version = "2007";
     branchName = branch;
     branchDesc = "A Nintendo 3DS Emulator, this branch contains additional features still under review";
     src = fetchFromGitHub {
       owner = "citra-emu";
       repo = pname;
       rev = "${branch}-${version}";
-      sha256 = "0zbm4nvjdprj4kyxqpas33ni0q5anxww4gvjw0mrw38ni3a1qlpw";
+      sha256 = "/1U50bDj+EB9o+4eY+aMYt74iA8iBPmv5qTv2TY0T8E=";
     };
   };
 }.${branch}
