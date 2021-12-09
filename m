From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] librsb: remove meta.badPlatforms
Date: Thu, 09 Dec 2021 14:47:17 +0000
Message-ID: <149865.patch.3c4b8aa18a01@nixpkgs.nixlore.dev>
In-Reply-To: <149865@nixpkgs.nixlore.dev>
References: <149865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149865/commits/3c4b8aa18a01d8c7a17b56c286808aae42870315
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

master already has `broken = stdenv.isDarwin;`
---
 pkgs/development/libraries/librsb/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/librsb/default.nix b/pkgs/development/libraries/librsb/default.nix
index 52f94e1858ee..fc9e6942020d 100644
--- a/pkgs/development/libraries/librsb/default.nix
+++ b/pkgs/development/libraries/librsb/default.nix
@@ -82,6 +82,5 @@ stdenv.mkDerivation rec {
     license = with licenses; [ lgpl3Plus ];
     maintainers = with maintainers; [ KarlJoad ];
     platforms = platforms.all;
-    badPlatforms = platforms.darwin;
   };
 }
