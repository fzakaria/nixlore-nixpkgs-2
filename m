From: "Piero Maddaleni" <pieromaddaleni03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nodejs-16_x: add patch for 16.6.1
Date: Mon, 09 Aug 2021 03:20:40 +0000
Message-ID: <133214.patch.78219b564355@nixpkgs.nixlore.dev>
In-Reply-To: <133214@nixpkgs.nixlore.dev>
References: <133214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133214/commits/78219b564355b15dc80fa39d5cef83273a98b422
X-GitHub-Login: piemadd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed trailing whitespace from line 21.
---
 pkgs/development/web/nodejs/v16.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/v16.nix b/pkgs/development/web/nodejs/v16.nix
index 23b6867e8282..51bdb086d074 100644
--- a/pkgs/development/web/nodejs/v16.nix
+++ b/pkgs/development/web/nodejs/v16.nix
@@ -18,7 +18,7 @@ in
         sha256 = "1narhk5dqdkbndh9hg0dn5ghhgrd6gsamjqszpivmp33nl5hgsx3";
       })
       # Brings Node version to 16.6.1 which may or may not be needed for Discord.js v13
-      # (Originally was, now isn't? Confusing, but should still be updated regardless)       
+      # (Originally was, now isn't? Confusing, but should still be updated regardless)
       (fetchpatch {
         url = "https://github.com/nodejs/node/commit/3d53ff8ff0e721f908d8aff7a3709bc6dbb07ebb.patch";
         sha256 = "0mz5wfhf2k1qf3d57h4r8b30izhyg93g5m9c8rljlzy6ih2ymcbr";
