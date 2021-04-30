From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fix typo
Date: Fri, 30 Apr 2021 09:26:24 +0000
Message-ID: <121251.patch.2958ea04b94a@nixpkgs.nixlore.dev>
In-Reply-To: <121251@nixpkgs.nixlore.dev>
References: <121251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121251/commits/2958ea04b94a8efc37a883fbc7c8c214bdf918e8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Cole Helbling <cole.e.helbling@outlook.com>
---
 doc/contributing/coding-conventions.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
index aaa3f3b167c6..0bc930f1ddb7 100644
--- a/doc/contributing/coding-conventions.chapter.md
+++ b/doc/contributing/coding-conventions.chapter.md
@@ -190,7 +190,7 @@
   instead of
 
   ```nix
-  buildInputs = if stdenv.isDarw then [ iconv ] else null;
+  buildInputs = if stdenv.isDarwin then [ iconv ] else null;
   ```
 
   An exception can be made when fixing a important bug without triggering a mass rebuild.
