From: =?utf-8?q?Th=C3=A9ophile_Wallez?= <theophile@wallez.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixpkgs/doc: fix typo in the signature of attrsets.zipAttrs
Date: Sun, 13 Mar 2022 13:06:53 +0000
Message-ID: <163995.patch.3f25903151bb@nixpkgs.nixlore.dev>
In-Reply-To: <163995@nixpkgs.nixlore.dev>
References: <163995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163995/commits/3f25903151bb8db613fe93a20dba79c63b0ddb4b
X-GitHub-Login: TWal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/library/attrsets.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/functions/library/attrsets.xml b/doc/functions/library/attrsets.xml
index a30f4edf4c19..052bfa1f6ae3 100644
--- a/doc/functions/library/attrsets.xml
+++ b/doc/functions/library/attrsets.xml
@@ -1474,7 +1474,7 @@ lib.attrsets.zipAttrsWith
  <section xml:id="function-library-lib.attrsets.zipAttrs">
   <title><function>lib.attrsets.zipAttrs</function></title>
 
-  <subtitle><literal>zipAttrsWith :: [ AttrSet ] -> AttrSet</literal>
+  <subtitle><literal>zipAttrs :: [ AttrSet ] -> AttrSet</literal>
   </subtitle>
 
   <xi:include href="./locations.xml" xpointer="lib.attrsets.zipAttrs" />
