From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Update nixos/modules/services/web-apps/mastodon.nix
Date: Fri, 11 Nov 2022 11:12:18 +0000
Message-ID: <200682.patch.bdcf58a50277@nixpkgs.nixlore.dev>
In-Reply-To: <200682@nixpkgs.nixlore.dev>
References: <200682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200682/commits/bdcf58a502775a6088dd89bc955ba5e03a8eaf86
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Naïm Favier <n@monade.li>
---
 nixos/modules/services/web-apps/mastodon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 1321b1ee633e..6b37fcb52145 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -236,7 +236,7 @@ in {
         example = "social.example.org";
         type = lib.types.str;
         default = cfg.localDomain;
-        defaultText = lib.literalexpression "localDomain";
+        defaultText = lib.literalExpression "localDomain";
       };
 
       secretKeyBaseFile = lib.mkOption {
