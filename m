From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] Revert "nixos/doc: add 21.11 release notes stub"
Date: Mon, 07 Jun 2021 07:49:35 +0000
Message-ID: <126048.patch.c294c2fb403e@nixpkgs.nixlore.dev>
In-Reply-To: <126048@nixpkgs.nixlore.dev>
References: <126048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126048/commits/c294c2fb403e209047a9a5bdf814e6117e55d31a
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6543c61311c0397775253dd3d7f1f41154fc6189.
---
 .../from_md/release-notes/rl-2111.section.xml     | 15 ---------------
 nixos/doc/manual/release-notes/release-notes.xml  |  1 -
 nixos/doc/manual/release-notes/rl-2111.section.md |  5 -----
 3 files changed, 21 deletions(-)
 delete mode 100644 nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
 delete mode 100644 nixos/doc/manual/release-notes/rl-2111.section.md

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
deleted file mode 100644
index abcf3406aa34..000000000000
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ /dev/null
@@ -1,15 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="release-21.11">
-  <title>Release 21.11 (<quote>?</quote>, 2021.11/??)</title>
-  <para>
-    In addition to numerous new and upgraded packages, this release has
-    the following highlights:
-  </para>
-  <itemizedlist spacing="compact">
-    <listitem>
-      <para>
-        Support is planned until the end of April 2022, handing over to
-        22.05.
-      </para>
-    </listitem>
-  </itemizedlist>
-</section>
diff --git a/nixos/doc/manual/release-notes/release-notes.xml b/nixos/doc/manual/release-notes/release-notes.xml
index 6d7899f6dcdb..e083d51406c7 100644
--- a/nixos/doc/manual/release-notes/release-notes.xml
+++ b/nixos/doc/manual/release-notes/release-notes.xml
@@ -8,7 +8,6 @@
   This section lists the release notes for each stable version of NixOS and
   current unstable revision.
  </para>
- <xi:include href="../from_md/release-notes/rl-2111.section.xml" />
  <xi:include href="rl-2105.xml" />
  <xi:include href="rl-2009.xml" />
  <xi:include href="rl-2003.xml" />
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
deleted file mode 100644
index 1499249148fb..000000000000
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ /dev/null
@@ -1,5 +0,0 @@
-# Release 21.11 (“?”, 2021.11/??) {#release-21.11}
-
-In addition to numerous new and upgraded packages, this release has the following highlights:
-
-* Support is planned until the end of April 2022, handing over to 22.05.
