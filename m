From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tootle: add platforms.linux to meta.platforms
Date: Wed, 09 Nov 2022 10:28:26 +0000
Message-ID: <200364.patch.dfe6ea4025b2@nixpkgs.nixlore.dev>
In-Reply-To: <200364@nixpkgs.nixlore.dev>
References: <200364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200364/commits/dfe6ea4025b2e99bcbb30528ff31e69179763372
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: Ensure this builds on the aarch64 builders.

(cherry picked from pull request #194135)
---
 pkgs/applications/misc/tootle/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/tootle/default.nix b/pkgs/applications/misc/tootle/default.nix
index a552b5721b32..8483c787ad75 100644
--- a/pkgs/applications/misc/tootle/default.nix
+++ b/pkgs/applications/misc/tootle/default.nix
@@ -94,5 +94,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/bleakgrey/tootle";
     license = licenses.gpl3;
     maintainers = with maintainers; [ dtzWill ];
+    platforms = platforms.linux;
   };
 }
