From: "Martin" <stackshadow@evilbrain.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gocyclo: Update release notes
Date: Mon, 08 Nov 2021 19:48:57 +0000
Message-ID: <145102.patch.5b2c331c5d0d@nixpkgs.nixlore.dev>
In-Reply-To: <145102@nixpkgs.nixlore.dev>
References: <145102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145102/commits/5b2c331c5d0d3a03d01c8a344fcf10f6623c09a0
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/release-notes/rl-2111.section.xml | 7 +++++++
 nixos/doc/manual/release-notes/rl-2111.section.md          | 2 ++
 2 files changed, 9 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index d7dfcb5381cc..518be341c237 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -1295,6 +1295,13 @@ Superuser created successfully.
           <literal>services.ddclient.passwordFile</literal>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The <literal>gocyclo</literal> package is now based on the
+          upstream version <literal>v0.3.1</literal> from
+          https://github.com/fzipp/gocyclo
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-21.11-notable-changes">
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 1c737542e7d2..657dfeba3486 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -392,6 +392,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The `services.ddclient.password` option was removed, and replaced with `services.ddclient.passwordFile`.
 
+- The `gocyclo` package is now based on the upstream version `v0.3.1` from https://github.com/fzipp/gocyclo
+
 ## Other Notable Changes {#sec-release-21.11-notable-changes}
 
 
