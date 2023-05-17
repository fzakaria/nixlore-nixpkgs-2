From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update doc/using/configuration.chapter.md
Date: Wed, 17 May 2023 01:23:44 +0000
Message-ID: <232324.patch.d851ded4cc84@nixpkgs.nixlore.dev>
In-Reply-To: <232324@nixpkgs.nixlore.dev>
References: <232324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232324/commits/d851ded4cc849a2bcaa1083398d17ee78e2c0713
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin.gagarin@tweag.io>
---
 doc/using/configuration.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index e3e4eaaba47c..2de8dc56759f 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -100,7 +100,7 @@ There are several ways to tweak how Nix handles a package which has been marked
     }
     ```
 
-    For a more useful example, try the following. This configuration only allows two specific unfree packages, "roon-server" and "vscode-fhs":
+    The following example only allows two specific unfree packages:
 
     ```nix
     {
