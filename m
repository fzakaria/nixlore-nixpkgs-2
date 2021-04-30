From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update doc/contributing/coding-conventions.chapter.md
Date: Fri, 30 Apr 2021 09:26:26 +0000
Message-ID: <121251.patch.e86eb6e8e6ef@nixpkgs.nixlore.dev>
In-Reply-To: <121251@nixpkgs.nixlore.dev>
References: <121251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121251/commits/e86eb6e8e6ef221e9832074a96cb6f7b45194201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/contributing/coding-conventions.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
index 869d4381f9fb..25477c80365a 100644
--- a/doc/contributing/coding-conventions.chapter.md
+++ b/doc/contributing/coding-conventions.chapter.md
@@ -193,7 +193,7 @@
   buildInputs = if stdenv.isDarwin then [ iconv ] else null;
   ```
 
-  An exception can be made when fixing a important bug without triggering a mass rebuild.
+  As an exception, an explicit conditional expression with null can be used when fixing a important bug without triggering a mass rebuild.
   If this is done a follow up pull request _should_ be created to change the code to `lib.optional(s)`.
 
 - Arguments should be listed in the order they are used, with the exception of `lib`, which always goes first.
