From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] build2: enable on all platforms
Date: Tue, 12 Oct 2021 00:18:45 +0000
Message-ID: <141305.patch.1f6d7365a978@nixpkgs.nixlore.dev>
In-Reply-To: <141305@nixpkgs.nixlore.dev>
References: <141305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141305/commits/1f6d7365a9789d9cefb7871b4d998e71a09e0b9d
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are working on darwin, and the upstream developers
even use them on windows.
---
 pkgs/development/libraries/libbpkg/default.nix        | 1 +
 pkgs/development/libraries/libbutl/default.nix        | 1 +
 pkgs/development/libraries/libodb-sqlite/default.nix  | 1 +
 pkgs/development/libraries/libodb/default.nix         | 1 +
 pkgs/development/tools/build-managers/build2/bdep.nix | 1 +
 pkgs/development/tools/build-managers/build2/bpkg.nix | 1 +
 6 files changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/libbpkg/default.nix b/pkgs/development/libraries/libbpkg/default.nix
index af505e600d9b..925b22effea2 100644
--- a/pkgs/development/libraries/libbpkg/default.nix
+++ b/pkgs/development/libraries/libbpkg/default.nix
@@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
     changelog = "https://git.build2.org/cgit/libbpkg/log";
     license = licenses.mit;
     maintainers = with maintainers; [ r-burns ];
+    platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/libraries/libbutl/default.nix b/pkgs/development/libraries/libbutl/default.nix
index 5bb6be030a4b..55aacf160f37 100644
--- a/pkgs/development/libraries/libbutl/default.nix
+++ b/pkgs/development/libraries/libbutl/default.nix
@@ -48,5 +48,6 @@ stdenv.mkDerivation rec {
     changelog = "https://git.build2.org/cgit/libbutl/log";
     license = licenses.mit;
     maintainers = with maintainers; [ r-burns ];
+    platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/libraries/libodb-sqlite/default.nix b/pkgs/development/libraries/libodb-sqlite/default.nix
index c534e903ca1c..467ae914087f 100644
--- a/pkgs/development/libraries/libodb-sqlite/default.nix
+++ b/pkgs/development/libraries/libodb-sqlite/default.nix
@@ -52,5 +52,6 @@ stdenv.mkDerivation rec {
     changelog = "https://git.codesynthesis.com/cgit/odb/libodb-sqlite/tree/NEWS";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ r-burns ];
+    platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/libraries/libodb/default.nix b/pkgs/development/libraries/libodb/default.nix
index 66887d46dcf2..17f316b2cefb 100644
--- a/pkgs/development/libraries/libodb/default.nix
+++ b/pkgs/development/libraries/libodb/default.nix
@@ -41,5 +41,6 @@ stdenv.mkDerivation rec {
     changelog = "https://git.codesynthesis.com/cgit/odb/libodb/tree/NEWS";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ r-burns ];
+    platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/tools/build-managers/build2/bdep.nix b/pkgs/development/tools/build-managers/build2/bdep.nix
index a752b7101971..adfaaf5da71b 100644
--- a/pkgs/development/tools/build-managers/build2/bdep.nix
+++ b/pkgs/development/tools/build-managers/build2/bdep.nix
@@ -45,5 +45,6 @@ stdenv.mkDerivation rec {
     changelog = "https://git.build2.org/cgit/bdep/tree/NEWS";
     license = licenses.mit;
     maintainers = with maintainers; [ r-burns ];
+    platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/tools/build-managers/build2/bpkg.nix b/pkgs/development/tools/build-managers/build2/bpkg.nix
index bbfea6c6c69d..95199e74294d 100644
--- a/pkgs/development/tools/build-managers/build2/bpkg.nix
+++ b/pkgs/development/tools/build-managers/build2/bpkg.nix
@@ -59,5 +59,6 @@ stdenv.mkDerivation rec {
     changelog = "https://git.build2.org/cgit/bpkg/tree/NEWS";
     license = licenses.mit;
     maintainers = with maintainers; [ r-burns ];
+    platforms = platforms.all;
   };
 }
