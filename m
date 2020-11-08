From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] treewide: mark broken, q-z
Date: Sun, 08 Nov 2020 16:25:52 +0000
Message-ID: <103150.patch.9a0b14b097d6@nixpkgs.nixlore.dev>
In-Reply-To: <103150@nixpkgs.nixlore.dev>
References: <103150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103150/commits/9a0b14b097d6e15ed718d38df5c48cec6caa98be
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/qmk_firmware/default.nix | 1 +
 pkgs/servers/rt/default.nix                    | 1 +
 pkgs/top-level/ruby-packages.nix               | 4 +++-
 3 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/misc/qmk_firmware/default.nix b/pkgs/development/misc/qmk_firmware/default.nix
index 38b1df3ca3b5..45fae5bd3051 100644
--- a/pkgs/development/misc/qmk_firmware/default.nix
+++ b/pkgs/development/misc/qmk_firmware/default.nix
@@ -36,4 +36,5 @@ in stdenv.mkDerivation {
     dfu-programmer
     dfu-util
   ];
+  meta.broken = true;
 }
diff --git a/pkgs/servers/rt/default.nix b/pkgs/servers/rt/default.nix
index 94fd1661c3f5..300bfbb890e2 100644
--- a/pkgs/servers/rt/default.nix
+++ b/pkgs/servers/rt/default.nix
@@ -98,5 +98,6 @@ stdenv.mkDerivation rec {
 
   meta = {
     platforms = stdenv.lib.platforms.unix;
+    broken = true;
   };
 }
diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index ef82be30b620..26eb44fb3ca0 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -1132,6 +1132,7 @@
       type = "gem";
     };
     version = "3.4.1";
+    meta.broken = true;
   };
   hashie = {
     groups = ["default"];
@@ -1721,6 +1722,7 @@
       type = "gem";
     };
     version = "3.4.1";
+    meta.broken = true;
   };
   parallel = {
     groups = ["default"];
@@ -2643,4 +2645,4 @@
     };
     version = "1.4.11";
   };
-}
\ No newline at end of file
+}
