From: "Stefan Schroeder" <ondekoza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Added new meta-attributes for screenshots
Date: Thu, 22 Oct 2020 21:46:49 +0000
Message-ID: <101417.patch.a3592ec85cdb@nixpkgs.nixlore.dev>
In-Reply-To: <101417@nixpkgs.nixlore.dev>
References: <101417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101417/commits/a3592ec85cdb58e37ee90f24a1e317e6c14b0ddf
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressing https://github.com/NixOS/nixos-search/issues/211#
---
 doc/stdenv/meta.xml | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/doc/stdenv/meta.xml b/doc/stdenv/meta.xml
index 9cef9360002c..1060ab11e0b7 100644
--- a/doc/stdenv/meta.xml
+++ b/doc/stdenv/meta.xml
@@ -289,6 +289,26 @@ meta.hydraPlatforms = [];
      </para>
     </listitem>
    </varlistentry>
+   <varlistentry>
+    <term>
+     <varname>screenshotThumb</varname>
+    </term>
+    <listitem>
+     <para>
+      This optional entry can be used to refer (with a URL) to a thumbnail sized screenshot of the package's application.
+     </para>
+    </listitem>
+   </varlistentry>
+   <varlistentry>
+    <term>
+     <varname>screenshotLarge</varname>
+    </term>
+    <listitem>
+     <para>
+      This optional entry can be used to refer (with a URL) to a screenshot of the package's application.
+     </para>
+    </listitem>
+   </varlistentry>
   </variablelist>
  </section>
  <section xml:id="sec-meta-license">
