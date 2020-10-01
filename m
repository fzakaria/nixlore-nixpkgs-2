From: =?utf-8?q?Hauke_L=C3=B6ffler?= <hloeffler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/text/rgxg/default.nix
Date: Thu, 01 Oct 2020 16:45:52 +0000
Message-ID: <99302.patch.d867f7a14b3b@nixpkgs.nixlore.dev>
In-Reply-To: <99302@nixpkgs.nixlore.dev>
References: <99302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99302/commits/d867f7a14b3bee8e760739add6c1c65be706fdb6
X-GitHub-Login: hloeffler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Doron Behar <doron.behar@gmail.com>
---
 pkgs/tools/text/rgxg/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/text/rgxg/default.nix b/pkgs/tools/text/rgxg/default.nix
index b480e71b34b4..b5e10a883a41 100644
--- a/pkgs/tools/text/rgxg/default.nix
+++ b/pkgs/tools/text/rgxg/default.nix
@@ -24,6 +24,5 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ hloeffler ];
     homepage = "https://rgxg.github.io/";
     downloadPage = "https://github.com/rgxg/rgxg/releases";
-    inherit version;
   };
 }
