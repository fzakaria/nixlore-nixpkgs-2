From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix outdated contributing to documentation
Date: Wed, 05 Jul 2023 10:16:42 +0000
Message-ID: <241656.patch.b751910048f0@nixpkgs.nixlore.dev>
In-Reply-To: <241656@nixpkgs.nixlore.dev>
References: <241656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241656/commits/b751910048f08be6accf496ac84fa91e49ebd069
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Shahar "Dawn" Or <mightyiampresence@gmail.com>
---
 doc/contributing/contributing-to-documentation.chapter.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/contributing/contributing-to-documentation.chapter.md b/doc/contributing/contributing-to-documentation.chapter.md
index 557473555f8a..7668629d4e26 100644
--- a/doc/contributing/contributing-to-documentation.chapter.md
+++ b/doc/contributing/contributing-to-documentation.chapter.md
@@ -25,6 +25,9 @@ As per [RFC 0072](https://github.com/NixOS/rfcs/pull/72), all new documentation
 
 Additional syntax extensions are available, all of which can be used in NixOS option documentation. The following extensions are currently used:
 
+- []{#ssec-contributing-markup-tables}
+  [GFM tables](https://github.github.com/gfm/#tables-extension-).
+
 - []{#ssec-contributing-markup-anchors}
   Explicitly defined **anchors** on headings, to allow linking to sections. These should be always used, to ensure the anchors can be linked even when the heading text changes, and to prevent conflicts between [automatically assigned identifiers](https://github.com/jgm/commonmark-hs/blob/master/commonmark-extensions/test/auto_identifiers.md).
 
