From: "novenary" <streetwalkermc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shotgun: add novenary to maintainers
Date: Tue, 13 Jun 2023 16:34:56 +0000
Message-ID: <237587.patch.dc8eaddb93d8@nixpkgs.nixlore.dev>
In-Reply-To: <237587@nixpkgs.nixlore.dev>
References: <237587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237587/commits/dc8eaddb93d8baec870f2c3735e6112e180517ec
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am upstream, so I think it's appropriate for me to be listed here too.
---
 pkgs/tools/graphics/shotgun/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/shotgun/default.nix b/pkgs/tools/graphics/shotgun/default.nix
index eab31c3bfda5..fd774726285b 100644
--- a/pkgs/tools/graphics/shotgun/default.nix
+++ b/pkgs/tools/graphics/shotgun/default.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage rec {
     description = "Minimal X screenshot utility";
     homepage = "https://github.com/neXromancers/shotgun";
     license = with licenses; [ mpl20 ];
-    maintainers = with maintainers; [ figsoda lumi ];
+    maintainers = with maintainers; [ figsoda lumi novenary ];
     platforms = platforms.linux;
   };
 }
