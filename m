From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] regenerate manual docbook
Date: Thu, 19 May 2022 03:21:39 +0000
Message-ID: <173568.patch.0c47b6d96b75@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568/commits/0c47b6d96b75fe2266ad99753458fd997b5799cb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/option-types.section.xml       | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/from_md/development/option-types.section.xml b/nixos/doc/manual/from_md/development/option-types.section.xml
index 444729292702..5243759eb4ff 100644
--- a/nixos/doc/manual/from_md/development/option-types.section.xml
+++ b/nixos/doc/manual/from_md/development/option-types.section.xml
@@ -442,10 +442,26 @@
           <literal>types.listOf</literal>
           <emphasis><literal>t</literal></emphasis>
         </term>
+        <listitem>
+          <para>
+            A list, probably but not certainly of
+            <emphasis><literal>t</literal></emphasis> type, e.g.
+            <literal>types.listOf int</literal>. Multiple definitions
+            are merged with list concatenation. The
+            <literal>check</literal> method will not examine the types
+            of the list elements.
+          </para>
+        </listitem>
+      </varlistentry>
+      <varlistentry>
+        <term>
+          <literal>types.listOf'</literal>
+          <emphasis><literal>t</literal></emphasis>
+        </term>
         <listitem>
           <para>
             A list of <emphasis><literal>t</literal></emphasis> type,
-            e.g. <literal>types.listOf int</literal>. Multiple
+            e.g. <literal>types.listOf' int</literal>. Multiple
             definitions are merged with list concatenation.
           </para>
         </listitem>
