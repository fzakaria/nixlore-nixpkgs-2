From: "Philip Potter" <philip.g.potter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: adding labels doesn't require commit rights
Date: Sat, 11 Jul 2020 16:18:17 +0000
Message-ID: <92941.patch.18cbfeae41c7@nixpkgs.nixlore.dev>
In-Reply-To: <92941@nixpkgs.nixlore.dev>
References: <92941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92941/commits/18cbfeae41c75d161244fdc5b63320a6f954ef22
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of [RFC 39][1], package maintainers are members of the NixOS github
organization who don't have commit rights.  However, they *do* have what
GitHub calls [Triage rights][2], which means that package maintainers
are able to add labels to PRs.  The documentation should make this
clear.

I don't know the right way to phrase this in the docs, but the current
text of "Requires commit rights" is definitely incorrect.

[1]: https://discourse.nixos.org/t/join-the-package-maintainer-team/3751
[2]: https://docs.github.com/en/github/setting-up-and-managing-organizations-and-teams/repository-permission-levels-for-an-organization#repository-access-for-each-permission-level
---
 doc/contributing/reviewing-contributions.xml | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/contributing/reviewing-contributions.xml b/doc/contributing/reviewing-contributions.xml
index fe79d8d992b1..2ff9c0596c8f 100644
--- a/doc/contributing/reviewing-contributions.xml
+++ b/doc/contributing/reviewing-contributions.xml
@@ -49,7 +49,7 @@
   <itemizedlist>
    <listitem>
     <para>
-     Add labels to the pull request. (Requires commit rights)
+     Add labels to the pull request. (Requires maintainer rights)
     </para>
     <itemizedlist>
      <listitem>
@@ -188,7 +188,7 @@
   <itemizedlist>
    <listitem>
     <para>
-     Add labels to the pull request. (Requires commit rights)
+     Add labels to the pull request. (Requires maintainer rights)
     </para>
     <itemizedlist>
      <listitem>
@@ -304,7 +304,7 @@
   <itemizedlist>
    <listitem>
     <para>
-     Add labels to the pull request. (Requires commit rights)
+     Add labels to the pull request. (Requires maintainer rights)
     </para>
     <itemizedlist>
      <listitem>
@@ -408,7 +408,7 @@
   <itemizedlist>
    <listitem>
     <para>
-     Add labels to the pull request. (Requires commit rights)
+     Add labels to the pull request. (Requires maintainer rights)
     </para>
     <itemizedlist>
      <listitem>
