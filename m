From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-notes: Fix the first lines for 22.05
Date: Mon, 23 May 2022 17:19:21 +0000
Message-ID: <174154.patch.c1c368194ef4@nixpkgs.nixlore.dev>
In-Reply-To: <174154@nixpkgs.nixlore.dev>
References: <174154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174154/commits/c1c368194ef4eeaccb38508e11e57b491b62f9a3
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They had the wrong order
---
 .../doc/manual/from_md/release-notes/rl-2205.section.xml  | 8 ++++----
 nixos/doc/manual/release-notes/rl-2205.section.md         | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index b3d6b6a1b956..35ac6bc68608 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -1,9 +1,5 @@
 <section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="sec-release-22.05">
   <title>Release 22.05 (“Quokka”, 2022.05/??)</title>
-  <para>
-    In addition to numerous new and upgraded packages, this release has
-    the following highlights:
-  </para>
   <itemizedlist spacing="compact">
     <listitem>
       <para>
@@ -14,6 +10,10 @@
   </itemizedlist>
   <section xml:id="sec-release-22.05-highlights">
     <title>Highlights</title>
+    <para>
+      In addition to numerous new and upgraded packages, this release
+      has the following highlights:
+    </para>
     <itemizedlist>
       <listitem>
         <para>
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index f8dc78eac7eb..29429df05fc8 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -1,11 +1,11 @@
 # Release 22.05 (“Quokka”, 2022.05/??) {#sec-release-22.05}
 
-In addition to numerous new and upgraded packages, this release has the following highlights:
-
 - Support is planned until the end of December 2022, handing over to 22.11.
 
 ## Highlights {#sec-release-22.05-highlights}
 
+In addition to numerous new and upgraded packages, this release has the following highlights:
+
 - The `firefox` browser on `x86_64-linux` is now making use of
   profile-guided optimization resulting in a much more responsive
   browsing experience.
