From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mongodb: update docs with eol and default version
Date: Sun, 08 May 2022 01:11:59 +0000
Message-ID: <172009.patch.b0ca6af5879e@nixpkgs.nixlore.dev>
In-Reply-To: <172009@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009/commits/b0ca6af5879e6a8a49509152bf5d296be3a72afc
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/from_md/release-notes/rl-2205.section.xml | 9 ---------
 .../doc/manual/from_md/release-notes/rl-2211.section.xml | 9 +++++++++
 nixos/doc/manual/release-notes/rl-2205.section.md        | 2 --
 nixos/doc/manual/release-notes/rl-2211.section.md        | 2 ++
 4 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index b6ff7d342035..245250e70914 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -2502,15 +2502,6 @@ sudo cp /var/lib/redis/dump.rdb /var/lib/redis-peertube/dump.rdb
           was updated to 0.3, adding support for audio and video calls.
         </para>
       </listitem>
-      <listitem>
-        <para>
-          MongoDB’s packages were updated to each latest major version
-          and versions older than 4.0 marked with
-          <literal>meta.known Vulnerabilities</literal> to flag as EOLed
-          by upstream yet still in tree to provide a clean upgrade path,
-          also MongoDB 5.x is the default version from now on.
-        </para>
-      </listitem>
       <listitem>
         <para>
           <literal>services.mattermost.plugins</literal> has been added
diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index bb5ada67ee2a..217bcb6cd701 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -237,6 +237,15 @@
           with Google Chrome and the Google Cast extension.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          MongoDB’s packages were updated to each latest major version
+          and versions older than 4.0 marked with
+          <literal>meta.known Vulnerabilities</literal> to flag as EOLed
+          by upstream yet still in tree to provide a clean upgrade path,
+          also MongoDB 5.x is the default version from now on.
+        </para>
+      </listitem>
       <listitem>
         <para>
           PHP 7.4 is no longer supported due to upstream not supporting
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 79bac16dbf6d..e83a7cd43b87 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -892,8 +892,6 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The [Dino](https://dino.im) XMPP client was updated to 0.3, adding support for audio and video calls.
 
-- MongoDB's packages were updated to each latest major version and versions older than 4.0 marked with `meta.known Vulnerabilities` to flag as EOLed by upstream yet still in tree to provide a clean upgrade path, also MongoDB 5.x is the default version from now on.
-
 - `services.mattermost.plugins` has been added to allow the declarative installation of Mattermost plugins.
   Plugins are automatically repackaged using autoPatchelf.
 
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index f9eb3ba657c5..f159405b2c1d 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -92,6 +92,8 @@ In addition to numerous new and upgraded packages, this release has the followin
   as it requires `qt4`, which reached its end-of-life 2015 and will no longer be supported by nixpkgs.
   [According to Barco](https://www.barco.com/de/support/knowledge-base/4380-can-i-use-linux-os-with-clickshare-base-units) many of their base unit models can be used with Google Chrome and the Google Cast extension.
 
+- MongoDB's packages were updated to each latest major version and versions older than 4.0 marked with `meta.known Vulnerabilities` to flag as EOLed by upstream yet still in tree to provide a clean upgrade path, also MongoDB 5.x is the default version from now on.
+
 - PHP 7.4 is no longer supported due to upstream not supporting this
   version for the entire lifecycle of the 22.11 release.
 
