From: "Nikolay Mokrinsky" <me@mokrinsky.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] openjdk{8,11,17,19}: version bump for darwin
Date: Sun, 16 Apr 2023 15:50:42 +0000
Message-ID: <226496.patch.3bfee3b00e3f@nixpkgs.nixlore.dev>
In-Reply-To: <226496@nixpkgs.nixlore.dev>
References: <226496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226496/commits/3bfee3b00e3f2fe2a15c0a8e68b32ea7be3f13f5
X-GitHub-Login: mokrinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/darwin/11.nix | 16 ++++++++--------
 pkgs/development/compilers/openjdk/darwin/17.nix | 12 ++++++------
 pkgs/development/compilers/openjdk/darwin/19.nix | 12 ++++++------
 pkgs/development/compilers/openjdk/darwin/8.nix  | 16 ++++++++--------
 4 files changed, 28 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/darwin/11.nix b/pkgs/development/compilers/openjdk/darwin/11.nix
index 1ca2901b048d..0a9879b32337 100644
--- a/pkgs/development/compilers/openjdk/darwin/11.nix
+++ b/pkgs/development/compilers/openjdk/darwin/11.nix
@@ -11,20 +11,20 @@ let
   dist = {
     x86_64-darwin = {
       arch = "x64";
-      zuluVersion = "11.48.21";
-      jdkVersion = "11.0.11";
+      zuluVersion = "11.62.17";
+      jdkVersion = "11.0.18";
       sha256 =
-        if enableJavaFX then "18bd9cd66d6abc6f8c627bc70278dc8fd4860e138e1dc9e170eddb89727ccc7b"
-        else "0v0n7h7i04pvna41wpdq2k9qiy70sbbqzqzvazfdvgm3gb22asw6";
+        if enableJavaFX then "0s4ylx650kcd6kc03dmkrn7swmknwrlha21givr6yhbwasvynd32"
+        else "1qqlg3q5fkmhki48ylf6gh0lwwgqaj0bh9ph6v8x8r3h31j1c5xx";
     };
 
     aarch64-darwin = {
       arch = "aarch64";
-      zuluVersion = "11.48.21";
-      jdkVersion = "11.0.11";
+      zuluVersion = "11.62.17";
+      jdkVersion = "11.0.18";
       sha256 =
-        if enableJavaFX then "ef0de2705c6c2d586812f7f3736b70e22b069545b38034816016f9f264ad43f9"
-        else "066whglrxx81c95grv2kxdbvyh32728ixhml2v44ildh549n4lhc";
+        if enableJavaFX then "0mda5s5ydyjxglfknzjydjgs2zyv9gwbh5pi02rhy6y3vwmvkky1"
+        else "011pfxnyh1xnpp9qxhf7fy5ddfrb54d7fvjxrvgq1lgrhfpmcgra";
     };
   }."${stdenv.hostPlatform.system}";
 
diff --git a/pkgs/development/compilers/openjdk/darwin/17.nix b/pkgs/development/compilers/openjdk/darwin/17.nix
index 51f12864de82..804e7ae13521 100644
--- a/pkgs/development/compilers/openjdk/darwin/17.nix
+++ b/pkgs/development/compilers/openjdk/darwin/17.nix
@@ -5,16 +5,16 @@ let
   dist = {
     x86_64-darwin = {
       arch = "x64";
-      zuluVersion = "17.34.19";
-      jdkVersion = "17.0.3";
-      sha256 = "sha256-qImyxVC2y2QhxuVZwamKPyo46+n+7ytIFXpYI0e6w2c=";
+      zuluVersion = "17.40.19";
+      jdkVersion = "17.0.6";
+      sha256 = "sha256-FxDIsvU9eHYMT0RuKRGaMvQK+wo4MPaMAtw3sReZq28=";
     };
 
     aarch64-darwin = {
       arch = "aarch64";
-      zuluVersion = "17.34.19";
-      jdkVersion = "17.0.3";
-      sha256 = "sha256-eaRX8Qa/Mqr9JhpHSEcf0Q9c4qmqLMgWqRhkEEwAjf8=";
+      zuluVersion = "17.40.19";
+      jdkVersion = "17.0.6";
+      sha256 = "sha256-917j+8F0TmYbphBYxMDDchf2/7JHEJh7ovvN+AGqRi4=";
     };
   }."${stdenv.hostPlatform.system}";
 
diff --git a/pkgs/development/compilers/openjdk/darwin/19.nix b/pkgs/development/compilers/openjdk/darwin/19.nix
index e582c4016a54..93d3024da124 100644
--- a/pkgs/development/compilers/openjdk/darwin/19.nix
+++ b/pkgs/development/compilers/openjdk/darwin/19.nix
@@ -5,16 +5,16 @@ let
   dist = {
     x86_64-darwin = {
       arch = "x64";
-      zuluVersion = "19.30.11";
-      jdkVersion = "19.0.1";
-      sha256 = "1h0qj0xgpxjy506ikbgdn74pi4860lsnh5n3q3bayfmn0pxc5ksn";
+      zuluVersion = "19.32.13";
+      jdkVersion = "19.0.2";
+      sha256 = "1h9ayv4zrqhqinljh6b75ng0yazm1dhmf3limaff6qxcx5d5f118";
     };
 
     aarch64-darwin = {
       arch = "aarch64";
-      zuluVersion = "19.30.11";
-      jdkVersion = "19.0.1";
-      sha256 = "0g8i371h5fv686xhiff0431sgvdk80lbp2lkz86jpfdv9lgg0qnk";
+      zuluVersion = "19.32.13";
+      jdkVersion = "19.0.2";
+      sha256 = "14b3zfr7i7hklgqh8419rrv66vy1rlcfpv7mbxxbwbwbjs6haz8p";
     };
   }."${stdenv.hostPlatform.system}";
 
diff --git a/pkgs/development/compilers/openjdk/darwin/8.nix b/pkgs/development/compilers/openjdk/darwin/8.nix
index 3048c53f10f2..0b1ef45ee2b4 100644
--- a/pkgs/development/compilers/openjdk/darwin/8.nix
+++ b/pkgs/development/compilers/openjdk/darwin/8.nix
@@ -11,20 +11,20 @@ let
   dist = {
     x86_64-darwin = {
       arch = "x64";
-      zuluVersion = "8.54.0.21";
-      jdkVersion = "8.0.292";
+      zuluVersion = "8.68.0.21";
+      jdkVersion = "8.0.362";
       sha256 =
-        if enableJavaFX then "e671f8990229b1ca2a76faabb21ba2f1a9e1f7211392e0f657225559be9b05c8"
-        else "1pgl0bir4r5v349gkxk54k6v62w241q7vw4gjxhv2g6pfq6hv7in";
+        if enableJavaFX then "0kscvpkimxn3x8nq3vzwfni1g0dz0hr7n8s54d15vh7ajhfrizz6"
+        else "06gnpa9b909aafkhmra1bjw8sa4qsw3934px9nrkrwfbfsbhy84v";
     };
 
     aarch64-darwin = {
       arch = "aarch64";
-      zuluVersion = "8.54.0.21";
-      jdkVersion = "8.0.292";
+      zuluVersion = "8.68.0.21";
+      jdkVersion = "8.0.362";
       sha256 =
-        if enableJavaFX then "8e901075cde2c31f531a34e8321ea4201970936abf54240a232e9389952afe84"
-        else "05w89wfjlfbpqfjnv6wisxmaf13qb28b2223f9264jyx30qszw1c";
+        if enableJavaFX then "0y7hnfk1db2z8pxvrr6dakiy2w1g7dlknssk3zk4fp7lay6vdl3y"
+        else "0m1lflgv12sslafsn0vvjqdnx7d1gi9pgkxx26k4z9zvjiqklsgl";
     };
   }."${stdenv.hostPlatform.system}";
 
