From: "Gregory Schwartz" <GregorySchwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Update pkgs/applications/science/biology/meme-suite/default.nix
Date: Mon, 05 Apr 2021 15:01:05 +0000
Message-ID: <118603.patch.19423b581341@nixpkgs.nixlore.dev>
In-Reply-To: <118603@nixpkgs.nixlore.dev>
References: <118603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118603/commits/19423b581341917105a271dc2a23bc6a02a44433
X-GitHub-Login: GregorySchwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/science/biology/meme-suite/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/biology/meme-suite/default.nix b/pkgs/applications/science/biology/meme-suite/default.nix
index 62435f5b8641..201e2efa5b8a 100644
--- a/pkgs/applications/science/biology/meme-suite/default.nix
+++ b/pkgs/applications/science/biology/meme-suite/default.nix
@@ -17,5 +17,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ gschwartz ];
     platforms = platforms.linux;
   };
-
 }
