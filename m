From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] Update nixos/modules/services/web-apps/mastodon.nix
Date: Fri, 11 Nov 2022 11:12:09 +0000
Message-ID: <200682.patch.ce7b5627d2e7@nixpkgs.nixlore.dev>
In-Reply-To: <200682@nixpkgs.nixlore.dev>
References: <200682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200682/commits/ce7b5627d2e720009b69876208f223929e756cc2
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index a5da569a5e6c..a6bab8966c1b 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -219,7 +219,7 @@ in {
       };
 
       webDomain = lib.mkOption {
-        description = lib.mdDoc "The web domain serving your Mastodon instance.";
+        description = lib.mdDoc "The web domain serving your Mastodon instance. If different to localDomain then a web-finger 301 redirect must be configured. See https://docs.joinmastodon.org/admin/config/";
         example = "social.example.org";
         type = lib.types.str;
       };
