From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/release-notes: mention default architecture bump
Date: Wed, 23 Nov 2022 14:03:10 +0000
Message-ID: <202526.patch.68806b003410@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526/commits/68806b0034104b14a6aa7e50a6e794d1d987ba14
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/from_md/release-notes/rl-2305.section.xml  | 11 ++++++++++-
 nixos/doc/manual/release-notes/rl-2305.section.md     |  3 +++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
index c8bd237dbb00..4c835f46e43f 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
@@ -10,7 +10,16 @@
       In addition to numerous new and upgraded packages, this release
       has the following highlights:
     </para>
-    <itemizedlist spacing="compact">
+    <itemizedlist>
+      <listitem>
+        <para>
+          On x86 platforms nixpkgs is now build by default with the
+          <literal>x86_64-v2</literal> microarchitecture level. This
+          means any x86 processor that does not support SSE4.2 and AES
+          instructions is no longer supported by the precompiled binary
+          cache.
+        </para>
+      </listitem>
       <listitem>
         <para>
           Cinnamon has been updated to 5.6, see
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index c438fdc1aaaf..9109a8b36422 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -8,6 +8,9 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- On x86 platforms nixpkgs is now build by default with the `x86_64-v2` microarchitecture level.
+  This means any x86 processor that does not support SSE4.2 and AES instructions is no longer supported by the precompiled binary cache.
+
 - Cinnamon has been updated to 5.6, see [the pull request](https://github.com/NixOS/nixpkgs/pull/201328#issue-1449910204) for what is changed.
 
 ## New Services {#sec-release-23.05-new-services}
