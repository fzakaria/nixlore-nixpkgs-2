From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] nixos/manual: moving contributing chapter toc entry
Date: Wed, 08 Feb 2023 15:18:02 +0000
Message-ID: <215324.patch.f1e888a53c6d@nixpkgs.nixlore.dev>
In-Reply-To: <215324@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324/commits/f1e888a53c6dfdb9ecdbebf0eb4178bb2f935931
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should be placed before the appendices, not between them. might
even have a good place in the development part, but that's a decision
for another day.
---
 nixos/doc/manual/manual.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/manual.xml b/nixos/doc/manual/manual.xml
index 158b3507a58e..d2ae3cb64c8a 100644
--- a/nixos/doc/manual/manual.xml
+++ b/nixos/doc/manual/manual.xml
@@ -14,11 +14,11 @@
  <xi:include href="administration/running.xml" />
 <!-- <xi:include href="userconfiguration.xml" /> -->
  <xi:include href="development/development.xml" />
+ <xi:include href="./from_md/contributing-to-this-manual.chapter.xml" />
  <appendix xml:id="ch-options">
   <title>Configuration Options</title>
   <xi:include href="./generated/options-db.xml"
                 xpointer="configuration-variable-list" />
  </appendix>
- <xi:include href="./from_md/contributing-to-this-manual.chapter.xml" />
  <xi:include href="release-notes/release-notes.xml" />
 </book>
