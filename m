From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] add a silly whitespace change to force ofborg to rerun EditorConfig
Date: Sun, 01 Jan 2023 23:57:31 +0000
Message-ID: <208686.patch.6ddf9b969bd1@nixpkgs.nixlore.dev>
In-Reply-To: <208686@nixpkgs.nixlore.dev>
References: <208686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208686/commits/6ddf9b969bd1a167354e1c882ae12ae637dd1770
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/meta.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index 76c6c8d23f1b..544d47102a58 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -97,7 +97,7 @@ rec {
        2. None of `meta.badPlatforms` pattern matches the given platform.
   */
   availableOn = platform: pkg:
-    ((!pkg?meta.platforms) || lib.any (platformMatch platform) pkg.meta.platforms) &&
+    ((! pkg?meta.platforms) || lib.any (platformMatch platform) pkg.meta.platforms) &&
     lib.all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or []);
 
   /* Get the corresponding attribute in lib.licenses
