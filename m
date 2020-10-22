From: "Stefan Schroeder" <ondekoza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Fix syntax error.
Date: Thu, 22 Oct 2020 21:46:51 +0000
Message-ID: <101417.patch.18d30dba4e90@nixpkgs.nixlore.dev>
In-Reply-To: <101417@nixpkgs.nixlore.dev>
References: <101417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101417/commits/18d30dba4e902016615abcc2adc9b98570948826
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/meta.xml | 2 --
 1 file changed, 2 deletions(-)

diff --git a/doc/stdenv/meta.xml b/doc/stdenv/meta.xml
index d973c8dcd16f..3ab93616d90e 100644
--- a/doc/stdenv/meta.xml
+++ b/doc/stdenv/meta.xml
@@ -310,8 +310,6 @@ meta.hydraPlatforms = [];
       This optional entry can be used to refer (with a URL) to a screenshot of the package's application. A good source of 
       appropriate screenshots is the website <link
           xlink:href="https://screenshots.debian.net/"> <filename>https://screenshots.debian.net/</filename></link>. The suggested size of an image is 800x600 pixels or less.
-     </para>.
-     <para>
        An example is provided in the pingus package:
        <programlisting>
          meta = {
