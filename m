From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Update lib/meta.nix
Date: Fri, 27 Jan 2023 10:36:40 +0000
Message-ID: <212939.patch.435618d9b3d4@nixpkgs.nixlore.dev>
In-Reply-To: <212939@nixpkgs.nixlore.dev>
References: <212939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212939/commits/435618d9b3d47f978d397a0ea2934b2b9e0b1dd6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Naïm Favier <n@monade.li>
---
 lib/meta.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index 44d2eb0ffd2f..5fd55c4e90d6 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -78,7 +78,7 @@ rec {
 
        2. (modern) a pattern for the entire platform structure (see `lib.systems.inspect.platformPatterns`).
 
-       3. (modern) a pattern for the platform `parsed` field.
+       3. (modern) a pattern for the platform `parsed` field (see `lib.systems.inspect.patterns`).
 
      We can inject these into a pattern for the whole of a structured platform,
      and then match that.
