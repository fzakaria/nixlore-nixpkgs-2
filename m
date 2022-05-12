From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: drop all unused versions
Date: Thu, 12 May 2022 19:39:47 +0000
Message-ID: <172745.patch.41e6bc803abf@nixpkgs.nixlore.dev>
In-Reply-To: <172745@nixpkgs.nixlore.dev>
References: <172745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172745/commits/41e6bc803abf705b93fad1ee9035f50996d1f3d3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/protobuf/3.10.nix | 6 ------
 pkgs/development/libraries/protobuf/3.12.nix | 6 ------
 pkgs/development/libraries/protobuf/3.13.nix | 6 ------
 pkgs/development/libraries/protobuf/3.14.nix | 6 ------
 pkgs/development/libraries/protobuf/3.15.nix | 6 ------
 pkgs/development/libraries/protobuf/3.16.nix | 6 ------
 pkgs/development/libraries/protobuf/3.18.nix | 6 ------
 pkgs/development/libraries/protobuf/3.6.nix  | 6 ------
 pkgs/development/libraries/protobuf/3.9.nix  | 6 ------
 pkgs/top-level/all-packages.nix              | 9 ---------
 10 files changed, 63 deletions(-)
 delete mode 100644 pkgs/development/libraries/protobuf/3.10.nix
 delete mode 100644 pkgs/development/libraries/protobuf/3.12.nix
 delete mode 100644 pkgs/development/libraries/protobuf/3.13.nix
 delete mode 100644 pkgs/development/libraries/protobuf/3.14.nix
 delete mode 100644 pkgs/development/libraries/protobuf/3.15.nix
 delete mode 100644 pkgs/development/libraries/protobuf/3.16.nix
 delete mode 100644 pkgs/development/libraries/protobuf/3.18.nix
 delete mode 100644 pkgs/development/libraries/protobuf/3.6.nix
 delete mode 100644 pkgs/development/libraries/protobuf/3.9.nix

diff --git a/pkgs/development/libraries/protobuf/3.10.nix b/pkgs/development/libraries/protobuf/3.10.nix
deleted file mode 100644
index 5ecb8e67f841..000000000000
--- a/pkgs/development/libraries/protobuf/3.10.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... }:
-
-callPackage ./generic-v3.nix {
-  version = "3.10.1";
-  sha256 = "1kbi2i1m5c7ss02ip8h0bdzvns4dgxx30a5c0iiph8g2ns02lr33";
-}
diff --git a/pkgs/development/libraries/protobuf/3.12.nix b/pkgs/development/libraries/protobuf/3.12.nix
deleted file mode 100644
index 6ea64a023800..000000000000
--- a/pkgs/development/libraries/protobuf/3.12.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... }:
-
-callPackage ./generic-v3.nix {
-  version = "3.12.4";
-  sha256 = "1gzvnd0g5hmx5ln39w7p4z4qphw87ksgsa1fgbpvi8d0asmwab2p";
-}
diff --git a/pkgs/development/libraries/protobuf/3.13.nix b/pkgs/development/libraries/protobuf/3.13.nix
deleted file mode 100644
index 8499ac069e84..000000000000
--- a/pkgs/development/libraries/protobuf/3.13.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... }:
-
-callPackage ./generic-v3.nix {
-  version = "3.13.0.1";
-  sha256 = "1r3hvbvjjww6pdk0mlg1lym7avxn8851xm8dg98bf4zq4vyrcw12";
-}
diff --git a/pkgs/development/libraries/protobuf/3.14.nix b/pkgs/development/libraries/protobuf/3.14.nix
deleted file mode 100644
index 82896b0dadee..000000000000
--- a/pkgs/development/libraries/protobuf/3.14.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... }:
-
-callPackage ./generic-v3.nix {
-  version = "3.14.0";
-  sha256 = "1k4kkb78kdbz732wsph07v3zy3cz7l1msk2byrfvp0nb02sfl3a4";
-}
diff --git a/pkgs/development/libraries/protobuf/3.15.nix b/pkgs/development/libraries/protobuf/3.15.nix
deleted file mode 100644
index e4783be6a351..000000000000
--- a/pkgs/development/libraries/protobuf/3.15.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... }:
-
-callPackage ./generic-v3.nix {
-  version = "3.15.8";
-  sha256 = "1q3k8axhq6g8fqczmd6kbgzpdplrrgygppym4x1l99lzhplx9rqv";
-}
diff --git a/pkgs/development/libraries/protobuf/3.16.nix b/pkgs/development/libraries/protobuf/3.16.nix
deleted file mode 100644
index fdbbed733d85..000000000000
--- a/pkgs/development/libraries/protobuf/3.16.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... }:
-
-callPackage ./generic-v3.nix {
-  version = "3.16.1";
-  sha256 = "sha256-eOwUyZtrmyh3HwLQ1kLnk+briaXQPrlUqtbFol/nGBo=";
-}
diff --git a/pkgs/development/libraries/protobuf/3.18.nix b/pkgs/development/libraries/protobuf/3.18.nix
deleted file mode 100644
index 0d5d2c652cba..000000000000
--- a/pkgs/development/libraries/protobuf/3.18.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... }:
-
-callPackage ./generic-v3.nix {
-  version = "3.18.2";
-  sha256 = "sha256-IXxVTZOAKVMuGCJtD32rVQRBJRWUJMEK2d+fPEmgzRU=";
-}
diff --git a/pkgs/development/libraries/protobuf/3.6.nix b/pkgs/development/libraries/protobuf/3.6.nix
deleted file mode 100644
index 16decc44e847..000000000000
--- a/pkgs/development/libraries/protobuf/3.6.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... }:
-
-callPackage ./generic-v3.nix {
-  version = "3.6.1.3";
-  sha256 = "1spj0d4flx6h3phxx3sg9r00yv734hina3365avkcz9brnm089c1";
-}
diff --git a/pkgs/development/libraries/protobuf/3.9.nix b/pkgs/development/libraries/protobuf/3.9.nix
deleted file mode 100644
index e74d5c527b1d..000000000000
--- a/pkgs/development/libraries/protobuf/3.9.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ... }:
-
-callPackage ./generic-v3.nix {
-  version = "3.9.2";
-  sha256 = "080zxa9w1pxp5y05aiwc0c8mlqkkh98wmid4l7m99cliphsd4qnn";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4d3a4be3f68..3f4bb46c9bc4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20127,19 +20127,10 @@ with pkgs;
   protobuf = protobuf3_19;
 
   protobuf3_19 = callPackage ../development/libraries/protobuf/3.19.nix { };
-  protobuf3_18 = callPackage ../development/libraries/protobuf/3.18.nix { };
   protobuf3_17 = callPackage ../development/libraries/protobuf/3.17.nix { };
-  protobuf3_16 = callPackage ../development/libraries/protobuf/3.16.nix { };
-  protobuf3_15 = callPackage ../development/libraries/protobuf/3.15.nix { };
-  protobuf3_14 = callPackage ../development/libraries/protobuf/3.14.nix { };
-  protobuf3_13 = callPackage ../development/libraries/protobuf/3.13.nix { };
-  protobuf3_12 = callPackage ../development/libraries/protobuf/3.12.nix { };
   protobuf3_11 = callPackage ../development/libraries/protobuf/3.11.nix { };
-  protobuf3_10 = callPackage ../development/libraries/protobuf/3.10.nix { };
-  protobuf3_9 = callPackage ../development/libraries/protobuf/3.9.nix { };
   protobuf3_8 = callPackage ../development/libraries/protobuf/3.8.nix { };
   protobuf3_7 = callPackage ../development/libraries/protobuf/3.7.nix { };
-  protobuf3_6 = callPackage ../development/libraries/protobuf/3.6.nix { };
 
   protobufc = callPackage ../development/libraries/protobufc/1.3.nix { };
 
