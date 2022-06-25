From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: regenerate
Date: Sat, 25 Jun 2022 08:59:41 +0000
Message-ID: <178961.patch.9ce75f675ec8@nixpkgs.nixlore.dev>
In-Reply-To: <178961@nixpkgs.nixlore.dev>
References: <178961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178961/commits/9ce75f675ec8bf9a8398a7f401dc0dc1d15e2828
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes whatever happened there.
---
 nixos/doc/manual/from_md/release-notes/rl-2211.section.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index db3c9da60a96..c8634941cd18 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -190,6 +190,7 @@
         </para>
       </listitem>
       <listitem>
+        <para>
           <literal>i18n.supportedLocales</literal> is now by default
           only generated with the default locale set in
           <literal>i18n.defaultLocale</literal>. This got copied over
@@ -199,7 +200,6 @@
         </para>
       </listitem>
       <listitem>
-        <para>
         <para>
           The <literal>isPowerPC</literal> predicate, found on
           <literal>platform</literal> attrsets
