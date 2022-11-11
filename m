From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Update nixos/modules/services/web-apps/mastodon.nix
Date: Fri, 11 Nov 2022 11:12:15 +0000
Message-ID: <200682.patch.156bd4988777@nixpkgs.nixlore.dev>
In-Reply-To: <200682@nixpkgs.nixlore.dev>
References: <200682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200682/commits/156bd4988777d594ac9d1a5ce89ede1d0d4a5f8f
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 6e8d93909d5e..9c8ad37d862c 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -229,7 +229,9 @@ in {
         description = lib.mdDoc ''
           The web domain serving your Mastodon instance. If different to
           localDomain then a manual web-finger 301 redirect must be
-          configured. See https://docs.joinmastodon.org/admin/config/
+          configured. Study https://docs.joinmastodon.org/admin/config/ before configuring
+          as this value cannot be changed once other servers federate
+          with you.
         '';
         example = "social.example.org";
         type = lib.types.str;
