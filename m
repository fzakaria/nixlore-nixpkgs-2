From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/functions/generators: fix code block
Date: Tue, 22 Jun 2021 12:06:16 +0000
Message-ID: <127788.patch.ad5deab11a9c@nixpkgs.nixlore.dev>
In-Reply-To: <127788@nixpkgs.nixlore.dev>
References: <127788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127788/commits/ad5deab11a9c2304d5a8b3497b092bcbd2015d6c
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small fixup of 606bf6d.
---
 doc/functions/generators.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/functions/generators.section.md b/doc/functions/generators.section.md
index bb8426d8087b..d54e5027c799 100644
--- a/doc/functions/generators.section.md
+++ b/doc/functions/generators.section.md
@@ -49,7 +49,7 @@ str\:ange:"very::strange"
 merge:"diff3"
 ```
 
-::: note
+::: {.note}
 Nix store paths can be converted to strings by enclosing a derivation attribute like so: `"${drv}"`.
 :::
 
