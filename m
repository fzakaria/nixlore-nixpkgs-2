From: "markuskowa" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/libraries/libint/default.nix
Date: Fri, 25 Jun 2021 10:11:48 +0000
Message-ID: <128083.patch.0c189519c484@nixpkgs.nixlore.dev>
In-Reply-To: <128083@nixpkgs.nixlore.dev>
References: <128083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128083/commits/0c189519c484f5120ae8e4e04d92adbe333d7917
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 pkgs/development/libraries/libint/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
index 6134fe565f01..6df3d5a7eb3e 100644
--- a/pkgs/development/libraries/libint/default.nix
+++ b/pkgs/development/libraries/libint/default.nix
@@ -72,6 +72,5 @@ stdenv.mkDerivation rec {
     license = with licenses; [ lgpl3Only gpl3Only ];
     maintainers = [ maintainers.markuskowa ];
     platforms = platforms.linux;
-    timeout = 3 * 3600; # Long build time, not parallelized.
   };
 }
