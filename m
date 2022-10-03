From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tootle: add platforms.linux to meta.platforms
Date: Mon, 03 Oct 2022 00:36:42 +0000
Message-ID: <194135.patch.ada82d2c0473@nixpkgs.nixlore.dev>
In-Reply-To: <194135@nixpkgs.nixlore.dev>
References: <194135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194135/commits/ada82d2c0473a12071f28376772de0f7977c3607
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: Ensure this builds on the aarch64 builders.
---
 pkgs/applications/misc/tootle/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/tootle/default.nix b/pkgs/applications/misc/tootle/default.nix
index 48b1b2d57e05..425612075968 100644
--- a/pkgs/applications/misc/tootle/default.nix
+++ b/pkgs/applications/misc/tootle/default.nix
@@ -93,5 +93,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/bleakgrey/tootle";
     license = licenses.gpl3;
     maintainers = with maintainers; [ dtzWill ];
+    platforms = platforms.linux;
   };
 }
