From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/lighthouse: add changelog
Date: Fri, 02 Jul 2021 12:05:39 +0000
Message-ID: <128984.patch.1bc520030d14@nixpkgs.nixlore.dev>
In-Reply-To: <128984@nixpkgs.nixlore.dev>
References: <128984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128984/commits/1bc520030d1445702d67c06bcde2df0cbba37175
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/from_md/release-notes/rl-2111.section.xml | 12 ++++++++++++
 nixos/doc/manual/release-notes/rl-2111.section.md    |  2 ++
 2 files changed, 14 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index aabe17cb328b..1b8609a677a9 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -381,6 +381,18 @@
           <link xlink:href="options.html#opt-services.seafile.enable">services.seafile</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://github.com/sigp/lighthouse">lighthouse</link>,
+          a Ethereum 2.0 client. Available as
+          <link xlink:href="options.html#opt-services.lighthouse">services.lighthouse</link>.
+          Can be used together with the
+          <link xlink:href="https://geth.ethereum.org/">geth</link>,
+          available as
+          <link xlink:href="options.html#opt-services.geth">services.geth</link>,
+          to run a node for staking ETH2.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-21.11-incompatibilities">
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index e500d77fa5da..41ecd24bb137 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -116,6 +116,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [seafile](https://www.seafile.com/en/home/), an open source file syncing & sharing software. Available as [services.seafile](options.html#opt-services.seafile.enable).
 
+- [lighthouse](https://github.com/sigp/lighthouse), a Ethereum 2.0 client. Available as [services.lighthouse](options.html#opt-services.lighthouse). Can be used together with the [geth](https://geth.ethereum.org/), available as [services.geth](options.html#opt-services.geth), to run a node for staking ETH2.
+
 ## Backward Incompatibilities {#sec-release-21.11-incompatibilities}
 
 - The `services.wakeonlan` option was removed, and replaced with `networking.interfaces.<name>.wakeOnLan`.
