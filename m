From: "Silvan Mosberger" <github@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update doc/contributing/contributing-to-documentation.chapter.md
Date: Wed, 05 Jul 2023 10:16:43 +0000
Message-ID: <241656.patch.731c21db9572@nixpkgs.nixlore.dev>
In-Reply-To: <241656@nixpkgs.nixlore.dev>
References: <241656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241656/commits/731c21db9572d3f33a2d6a7f2eded4959b5ce80b
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 doc/contributing/contributing-to-documentation.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/contributing/contributing-to-documentation.chapter.md b/doc/contributing/contributing-to-documentation.chapter.md
index 7668629d4e26..fd66f5cb7393 100644
--- a/doc/contributing/contributing-to-documentation.chapter.md
+++ b/doc/contributing/contributing-to-documentation.chapter.md
@@ -26,7 +26,7 @@ As per [RFC 0072](https://github.com/NixOS/rfcs/pull/72), all new documentation
 Additional syntax extensions are available, all of which can be used in NixOS option documentation. The following extensions are currently used:
 
 - []{#ssec-contributing-markup-tables}
-  [GFM tables](https://github.github.com/gfm/#tables-extension-).
+  Tables, using the [GitHub-flavored Markdown syntax](https://github.github.com/gfm/#tables-extension-).
 
 - []{#ssec-contributing-markup-anchors}
   Explicitly defined **anchors** on headings, to allow linking to sections. These should be always used, to ensure the anchors can be linked even when the heading text changes, and to prevent conflicts between [automatically assigned identifiers](https://github.com/jgm/commonmark-hs/blob/master/commonmark-extensions/test/auto_identifiers.md).
