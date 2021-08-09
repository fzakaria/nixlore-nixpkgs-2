From: "Piero Maddaleni" <pieromaddaleni03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nodejs-16_x: add patch for 16.6.1
Date: Mon, 09 Aug 2021 03:20:37 +0000
Message-ID: <133214.patch.210b0f41ead1@nixpkgs.nixlore.dev>
In-Reply-To: <133214@nixpkgs.nixlore.dev>
References: <133214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133214/commits/210b0f41ead1a3ea053733fc0d6c3aadb971b36a
X-GitHub-Login: piemadd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed accidental comma in array.
---
 pkgs/development/web/nodejs/v16.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/v16.nix b/pkgs/development/web/nodejs/v16.nix
index 8d3e3f1324a0..23b6867e8282 100644
--- a/pkgs/development/web/nodejs/v16.nix
+++ b/pkgs/development/web/nodejs/v16.nix
@@ -16,7 +16,7 @@ in
       (fetchpatch {
         url = "https://github.com/nodejs/node/commit/9d950a0956bf2c3dd87bacb56807f37e16a91db4.patch";
         sha256 = "1narhk5dqdkbndh9hg0dn5ghhgrd6gsamjqszpivmp33nl5hgsx3";
-      }), 
+      })
       # Brings Node version to 16.6.1 which may or may not be needed for Discord.js v13
       # (Originally was, now isn't? Confusing, but should still be updated regardless)       
       (fetchpatch {
