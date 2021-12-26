From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/funkwhale: add to release notes
Date: Sun, 26 Dec 2021 00:33:13 +0000
Message-ID: <152160.patch.275c57a02295@nixpkgs.nixlore.dev>
In-Reply-To: <152160@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160/commits/275c57a0229526fecf998c428ddbfa1c70a47416
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/from_md/release-notes/rl-2205.section.xml   | 10 ++++++++++
 nixos/doc/manual/release-notes/rl-2205.section.md      |  2 ++
 2 files changed, 12 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 9cf27e56827a..c94a6b2fb7cb 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -91,6 +91,16 @@
           <link xlink:href="option.html#opt-services.matrix-conduit.enable">services.matrix-conduit</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://funkwhale.audio/">Funkwhale</link>,
+          a social platform to enjoy and share music. It supports
+          streaming and transcoding audio and promotes decentralization
+          by allow you to share parts of your library via ActivityPub.
+          Available as
+          <link linkend="opt-services.funkwhale.enable">services.funkwhale</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://www.elastic.co/guide/en/beats/filebeat/current/filebeat-overview.html">filebeat</link>,
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 58a1b23d17bf..0dcc7b9e8fb3 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -29,6 +29,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [matrix-conduit](https://conduit.rs/), a simple, fast and reliable chat server powered by matrix. Available as [services.matrix-conduit](option.html#opt-services.matrix-conduit.enable).
 
+- [Funkwhale](https://funkwhale.audio/), a social platform to enjoy and share music. It supports streaming and transcoding audio and promotes decentralization by allow you to share parts of your library via ActivityPub. Available as [services.funkwhale](#opt-services.funkwhale.enable).
+
 - [filebeat](https://www.elastic.co/guide/en/beats/filebeat/current/filebeat-overview.html), a lightweight shipper for forwarding and centralizing log data. Available as [services.filebeat](#opt-services.filebeat.enable).
 
 - [apfs](https://github.com/linux-apfs/linux-apfs-rw), a kernel module for mounting the Apple File System (APFS).
