From: "Julian Arni" <jkarni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/language-frameworks/haskell: doc fix
Date: Tue, 06 Jun 2023 10:32:40 +0000
Message-ID: <236252.patch.159340171e74@nixpkgs.nixlore.dev>
In-Reply-To: <236252@nixpkgs.nixlore.dev>
References: <236252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236252/commits/159340171e745b5e8ea853673dbbea42fac3fd59
X-GitHub-Login: jkarni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix haskell setBuildTargets doc
---
 doc/languages-frameworks/haskell.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
index 894eba1494e5..87da2e63663a 100644
--- a/doc/languages-frameworks/haskell.section.md
+++ b/doc/languages-frameworks/haskell.section.md
@@ -1057,7 +1057,7 @@ benchmark component.
 `dontBenchmark drv`
 : Set `doBenchmark` to `false` for `drv`.
 
-`setBuildTargets list drv`
+`setBuildTargets drv list`
 : Sets the `buildTarget` argument for `drv` so that the targets specified in `list` are built.
 
 `doCoverage drv`
