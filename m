From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Update lib/systems/inspect.nix
Date: Fri, 27 Jan 2023 10:36:41 +0000
Message-ID: <212939.patch.009a3f1857a8@nixpkgs.nixlore.dev>
In-Reply-To: <212939@nixpkgs.nixlore.dev>
References: <212939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212939/commits/009a3f1857a89c9f085b03e85410c0713a9d451f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Naïm Favier <n@monade.li>
---
 lib/systems/inspect.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 65a9100f1993..104b735826b1 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -98,6 +98,6 @@ rec {
   # apply only to the `parsed` field.
 
   platformPatterns = {
-    isStatic       = { parsed = {}; isStatic = true; };
+    isStatic = { parsed = {}; isStatic = true; };
   };
 }
