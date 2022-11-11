From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] Update nixos/modules/services/web-apps/mastodon.nix
Date: Fri, 11 Nov 2022 11:12:12 +0000
Message-ID: <200682.patch.282b48e30c63@nixpkgs.nixlore.dev>
In-Reply-To: <200682@nixpkgs.nixlore.dev>
References: <200682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200682/commits/282b48e30c630b4a2805c57817c27ee5bbc2e33f
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 33067a559594..0fc04e6136f5 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -213,7 +213,7 @@ in {
       };
 
       localDomain = lib.mkOption {
-        description = lib.mdDoc "The domain serving your Mastodon instance. Configure with example.com here to enable pretty @username@example.com style usernames";
+        description = lib.mdDoc "The domain serving your Mastodon instance. If webDomain is configured to host the application on a subdomain then enable pretty @username@example.com style usernames on your domain root is possible";
         example = "example.org";
         type = lib.types.str;
       };
