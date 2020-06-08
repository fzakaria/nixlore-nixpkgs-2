From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing_bcachefs : 5.3.2020.04.04 -> 5.6.2020.06.04
Date: Mon, 08 Jun 2020 22:54:42 +0000
Message-ID: <89855.patch.651742d4c371@nixpkgs.nixlore.dev>
In-Reply-To: <89855@nixpkgs.nixlore.dev>
References: <89855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89855/commits/651742d4c371d38cd42aeaad05f9db3781ead126
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
index 456913c5e6d1..6065e69ef34b 100644
--- a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
+++ b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
@@ -1,14 +1,15 @@
 { stdenv, buildPackages, fetchgit, fetchpatch, perl, buildLinux, ... } @ args:
 
 buildLinux (args // {
-  version = "5.3.2020.04.04";
-  modDirVersion = "5.3.0";
+  version = "5.6.2020.06.04";
+  modDirVersion = "5.6.0";
 
   src = fetchgit {
     url = "https://evilpiepirate.org/git/bcachefs.git";
-    rev = "a27d7265e75f6d65c2b972ce4ac27abfc153c230";
-    sha256 = "0wnjl4xs7073d5ipcsplv5qpcxb7zpfqd5gqvh3mhqc5j3qn816x";
+    rev = "c9b4a210f946889f56654dda24dd8ced3b1aac24";
+    sha256 = "062mh12kfw0wnz5jkm9w1vvk2bf3rkgs4r8rkikmdlscamyikgli";
   };
+  
 
   extraConfig = "BCACHEFS_FS m";
 
