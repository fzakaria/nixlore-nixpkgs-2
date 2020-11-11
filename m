From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup: anchors
Date: Wed, 11 Nov 2020 22:12:07 +0000
Message-ID: <103506.patch.ccf5765381f4@nixpkgs.nixlore.dev>
In-Reply-To: <103506@nixpkgs.nixlore.dev>
References: <103506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103506/commits/ccf5765381f41c1276f417ef821cfb512f7a17fc
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.xml | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/doc/stdenv/stdenv.xml b/doc/stdenv/stdenv.xml
index f17e99eaf2e7..fa798f9073c3 100644
--- a/doc/stdenv/stdenv.xml
+++ b/doc/stdenv/stdenv.xml
@@ -2113,8 +2113,7 @@ postInstall = ''
     </varlistentry>
 
     <varlistentry>
-     <term>
-      <anchor xml:id="cmake"/>
+     <term xml:id="cmake">
        cmake
      </term>
      <listitem>
@@ -2129,7 +2128,7 @@ cmake ..</programlisting>
        <title>Variables controlling CMake</title>
        <varlistentry>
         <term>
-         <varname>cmakeFlags</varname>
+         <varname xml:id="cmake-cmakeflags">cmakeFlags</varname>
         </term>
         <listitem>
          <para>
@@ -2139,7 +2138,7 @@ cmake ..</programlisting>
        </varlistentry>
        <varlistentry>
         <term>
-         <varname>cmakeFlagsArray</varname>
+         <varname xml:id="cmake-cmakeflagsarray">cmakeFlagsArray</varname>
         </term>
         <listitem>
          <para>
@@ -2149,7 +2148,7 @@ cmake ..</programlisting>
        </varlistentry>
        <varlistentry>
         <term>
-         <varname>dontUseCmakeBuildDir</varname>
+         <varname xml:id="cmake-dontusecmakebuilddir">dontUseCmakeBuildDir</varname>
         </term>
         <listitem>
          <para>
@@ -2159,7 +2158,7 @@ cmake ..</programlisting>
        </varlistentry>
        <varlistentry>
         <term>
-         <varname>cmakeDir</varname>
+         <varname xml:id="cmake-cmakedir">cmakeDir</varname>
         </term>
         <listitem>
          <para>
@@ -2169,7 +2168,7 @@ cmake ..</programlisting>
        </varlistentry>
        <varlistentry>
         <term>
-         <varname>dontFixCmake</varname>
+         <varname xml:id="cmake-dontfixcmake">dontFixCmake</varname>
         </term>
         <listitem>
          <para>
@@ -2179,7 +2178,7 @@ cmake ..</programlisting>
        </varlistentry>
        <varlistentry>
         <term>
-         <varname>dontAddPrefix</varname>
+         <varname xml:id="cmake-dontaddprefix">dontAddPrefix</varname>
         </term>
         <listitem>
          <para>
@@ -2189,7 +2188,7 @@ cmake ..</programlisting>
        </varlistentry>
        <varlistentry>
         <term>
-         <varname>doCheck</varname>
+         <varname xml:id="cmake-docheck">doCheck</varname>
         </term>
         <listitem>
          <para>
@@ -2199,7 +2198,7 @@ cmake ..</programlisting>
        </varlistentry>
        <varlistentry>
         <term>
-         <varname>dontUseCmakeConfigure</varname>
+         <varname xml:id="cmake-dontusecmakeconfigure">dontUseCmakeConfigure</varname>
         </term>
         <listitem>
          <para>
