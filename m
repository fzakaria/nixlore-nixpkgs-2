From: "Martino Fontana" <tinozzo123@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itch: fix hash
Date: Wed, 27 Jul 2022 21:01:28 +0000
Message-ID: <183147.patch.c09d73259aae@nixpkgs.nixlore.dev>
In-Reply-To: <183147@nixpkgs.nixlore.dev>
References: <183147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183147/commits/c09d73259aaef46364a52fbf509c6e618d137765
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/itch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
index 991623b6c9f7..7aed72dd531d 100644
--- a/pkgs/games/itch/default.nix
+++ b/pkgs/games/itch/default.nix
@@ -40,7 +40,7 @@ stdenvNoCC.mkDerivation rec {
         owner = "itchio";
         repo = pname;
         rev = "v${version}";
-        hash = "sha256-1L6STTBHA9xL9IaERaH2OTvurTSng1D+P3KoW0ucEJc=";
+        hash = "sha256-DZBmf8fe0zw5uiQjNKXw8g/vU2hjNDa87z/7XuhyXog=";
         inherit sparseCheckout;
       } + sparseCheckout;
 
