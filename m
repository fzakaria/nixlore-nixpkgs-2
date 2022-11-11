From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] nits
Date: Fri, 11 Nov 2022 11:12:16 +0000
Message-ID: <200682.patch.834b0e8528a1@nixpkgs.nixlore.dev>
In-Reply-To: <200682@nixpkgs.nixlore.dev>
References: <200682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200682/commits/834b0e8528a14d3575e67666a05210867ba7e37e
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 9c8ad37d862c..705cd0557d39 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -229,9 +229,9 @@ in {
         description = lib.mdDoc ''
           The web domain serving your Mastodon instance. If different to
           localDomain then a manual web-finger 301 redirect must be
-          configured. Study https://docs.joinmastodon.org/admin/config/ before configuring
-          as this value cannot be changed once other servers federate
-          with you.
+          configured. Study https://docs.joinmastodon.org/admin/config/ 
+          before configuring as this value cannot be changed once other
+          servers federate with you.
         '';
         example = "social.example.org";
         type = lib.types.str;
