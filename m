From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-manual: link to sources
Date: Wed, 23 Sep 2020 12:30:18 +0000
Message-ID: <98563.patch.5fe818329d4c@nixpkgs.nixlore.dev>
In-Reply-To: <98563@nixpkgs.nixlore.dev>
References: <98563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98563/commits/5fe818329d4c55227a29151ed856014247cee707
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to contribute to the nixos-manual but it took me a while to figure out
where it sources were. This should make that easier ;).
---
 nixos/doc/manual/manual-contrib/manual-contrib.xml | 13 +++++++++++++
 nixos/doc/manual/manual.xml                        |  1 +
 2 files changed, 14 insertions(+)
 create mode 100644 nixos/doc/manual/manual-contrib/manual-contrib.xml

diff --git a/nixos/doc/manual/manual-contrib/manual-contrib.xml b/nixos/doc/manual/manual-contrib/manual-contrib.xml
new file mode 100644
index 000000000000..469831798d97
--- /dev/null
+++ b/nixos/doc/manual/manual-contrib/manual-contrib.xml
@@ -0,0 +1,13 @@
+<appendix xmlns="http://docbook.org/ns/docbook"
+          xmlns:xlink="http://www.w3.org/1999/xlink"
+          xmlns:xi="http://www.w3.org/2001/XInclude"
+          version="5.0"
+          xml:id="ch-manual-contrib">
+ <title>Contributing to this manual</title>
+ <para>
+  The NixOS manual is maintained as part of the
+  <link xlink:href="https://github.com/nixos/nixpkgs">nixpkgs</link> collection.
+  You can find the sources and documentation on how to build them in
+  the <link xlink:href="https://github.com/nixos/nixpkgs/tree/master/nixos/doc/manual">nixos/doc/manual</link> directory.
+ </para>
+</appendix>
diff --git a/nixos/doc/manual/manual.xml b/nixos/doc/manual/manual.xml
index 18a67a2dd941..020909595f84 100644
--- a/nixos/doc/manual/manual.xml
+++ b/nixos/doc/manual/manual.xml
@@ -20,4 +20,5 @@
                 xpointer="configuration-variable-list" />
  </appendix>
  <xi:include href="release-notes/release-notes.xml" />
+ <xi:include href="manual-contrib/manual-contrib.xml" />
 </book>
