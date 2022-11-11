From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Update nixos/modules/services/web-apps/mastodon.nix
Date: Fri, 11 Nov 2022 11:12:10 +0000
Message-ID: <200682.patch.cb3ae6a139a8@nixpkgs.nixlore.dev>
In-Reply-To: <200682@nixpkgs.nixlore.dev>
References: <200682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200682/commits/cb3ae6a139a8bcdeb7b80a11aba074987810ec78
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index a6bab8966c1b..8a834036a6b5 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -219,7 +219,7 @@ in {
       };
 
       webDomain = lib.mkOption {
-        description = lib.mdDoc "The web domain serving your Mastodon instance. If different to localDomain then a web-finger 301 redirect must be configured. See https://docs.joinmastodon.org/admin/config/";
+        description = lib.mdDoc "The web domain serving your Mastodon instance. If different to localDomain then a manual web-finger 301 redirect must be configured. See https://docs.joinmastodon.org/admin/config/";
         example = "social.example.org";
         type = lib.types.str;
       };
