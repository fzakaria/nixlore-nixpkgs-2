From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs/doc: generate consistent docbook ids
Date: Thu, 28 Jul 2022 18:10:04 +0000
Message-ID: <183422.patch.10670b0b9664@nixpkgs.nixlore.dev>
In-Reply-To: <183422@nixpkgs.nixlore.dev>
References: <183422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183422/commits/10670b0b96649d3eebffecb84f6d258cdcfc045d
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to make diff'ing different versions of the generated docs less noisy
---
 doc/doc-support/parameters.xml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/doc-support/parameters.xml b/doc/doc-support/parameters.xml
index e4b33e66ee4d..8b413dcd337a 100644
--- a/doc/doc-support/parameters.xml
+++ b/doc/doc-support/parameters.xml
@@ -11,4 +11,5 @@
  <xsl:param name="toc.section.depth" select="0" />
  <xsl:param name="admon.style" select="''" />
  <xsl:param name="callout.graphics.extension" select="'.svg'" />
+ <xsl:param name="generate.consistent.ids" select="1" />
 </xsl:stylesheet>
