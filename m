From: "Joe Doyle" <joethedoyle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
Date: Fri, 10 Dec 2021 04:40:11 +0000
Message-ID: <149985.patch.a4a54a658e24@nixpkgs.nixlore.dev>
In-Reply-To: <149985@nixpkgs.nixlore.dev>
References: <149985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149985/commits/a4a54a658e24ffa48b7e90fbd7542fcdb4092032
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Joel <jyooru+github@protonmail.ch>
---
 .../networking/browsers/tor-browser-bundle-bin/default.nix     | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
index 701f84f8c2e5..5019fe5722f9 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
@@ -105,8 +105,7 @@ let
         "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux32-${version}_${lang}.tar.xz"
         "https://tor.eff.org/dist/torbrowser/${version}/tor-browser-linux32-${version}_${lang}.tar.xz"
       ];
-      # TODO
-      sha256 = "1111111111111111111111111111111111111111111111111111";
+      sha256 = "1blp4z9rmnnsvl3bk0ajdccvpzfshnpyijjfiqb9ma02qw2z0gff";
     };
   };
 in
