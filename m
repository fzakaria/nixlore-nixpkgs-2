From: "Stefan Schroeder" <ondekoza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Applied review-comments
Date: Thu, 22 Oct 2020 21:46:50 +0000
Message-ID: <101417.patch.5c6c426738a9@nixpkgs.nixlore.dev>
In-Reply-To: <101417@nixpkgs.nixlore.dev>
References: <101417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101417/commits/5c6c426738a9da63bd9789b752c0b0122dab8a85
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/meta.xml | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/doc/stdenv/meta.xml b/doc/stdenv/meta.xml
index 1060ab11e0b7..d973c8dcd16f 100644
--- a/doc/stdenv/meta.xml
+++ b/doc/stdenv/meta.xml
@@ -295,7 +295,9 @@ meta.hydraPlatforms = [];
     </term>
     <listitem>
      <para>
-      This optional entry can be used to refer (with a URL) to a thumbnail sized screenshot of the package's application.
+      This optional entry can be used to refer (with a URL) to a thumbnail sized screenshot of the package's application. A good source of 
+      appropriate screenshots is the website <link
+          xlink:href="https://screenshots.debian.net/"> <filename>https://screenshots.debian.net/</filename></link>. The suggested size of a thumbnail image is 160x120 pixels or less.
      </para>
     </listitem>
    </varlistentry>
@@ -305,7 +307,19 @@ meta.hydraPlatforms = [];
     </term>
     <listitem>
      <para>
-      This optional entry can be used to refer (with a URL) to a screenshot of the package's application.
+      This optional entry can be used to refer (with a URL) to a screenshot of the package's application. A good source of 
+      appropriate screenshots is the website <link
+          xlink:href="https://screenshots.debian.net/"> <filename>https://screenshots.debian.net/</filename></link>. The suggested size of an image is 800x600 pixels or less.
+     </para>.
+     <para>
+       An example is provided in the pingus package:
+       <programlisting>
+         meta = {
+             [...]
+             screenshotThumb = "https://screenshots.debian.net/thumbnail/pingus";
+             screenshotLarge = "https://screenshots.debian.net/screenshot/pingus";
+         };
+       </programlisting>
      </para>
     </listitem>
    </varlistentry>
