From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] opengist: enable structuredAttrs
Date: Sun, 13 Dec 2026 10:18:06 +0000
Message-ID: <601776.patch.d4f725230ad7@nixpkgs.nixlore.dev>
In-Reply-To: <601776@nixpkgs.nixlore.dev>
References: <601776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601776/commits/d4f725230ad746cd59e88990927c22bafd72f236
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opengist/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
index d9422d3fffbc..d09342e60aea 100644
--- a/pkgs/by-name/op/opengist/package.nix
+++ b/pkgs/by-name/op/opengist/package.nix
@@ -40,6 +40,7 @@ buildGoModule (finalAttrs: {
   };
 
   vendorHash = "sha256-sC8oTwNQN6fOqYTfd6XZX10MAOfxdQlDOu5UKlQq4ms=";
+  __structuredAttrs = true;
 
   tags = [ "fs_embed" ];
 
