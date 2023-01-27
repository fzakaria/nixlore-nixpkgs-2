From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update lib/meta.nix
Date: Fri, 27 Jan 2023 10:36:39 +0000
Message-ID: <212939.patch.6f942d4a17c1@nixpkgs.nixlore.dev>
In-Reply-To: <212939@nixpkgs.nixlore.dev>
References: <212939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212939/commits/6f942d4a17c11874c5d345ea3f872a0f54bce9bd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Naïm Favier <n@monade.li>
---
 lib/meta.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index 40d6948ebdc7..44d2eb0ffd2f 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -76,7 +76,7 @@ rec {
 
        1. (legacy) a system string.
 
-       2. (modern) a pattern for the entire platform structure.
+       2. (modern) a pattern for the entire platform structure (see `lib.systems.inspect.platformPatterns`).
 
        3. (modern) a pattern for the platform `parsed` field.
 
