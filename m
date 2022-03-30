From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/78] meme-suite: expand platforms to unix
Date: Wed, 30 Mar 2022 05:48:04 +0000
Message-ID: <166371.patch.ab4de898a283@nixpkgs.nixlore.dev>
In-Reply-To: <166371@nixpkgs.nixlore.dev>
References: <166371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166371/commits/ab4de898a28346658738fd6584f2b53284c31156
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/meme-suite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/meme-suite/default.nix b/pkgs/applications/science/biology/meme-suite/default.nix
index bfa561437e74..a653c6128be4 100644
--- a/pkgs/applications/science/biology/meme-suite/default.nix
+++ b/pkgs/applications/science/biology/meme-suite/default.nix
@@ -16,6 +16,6 @@ stdenv.mkDerivation rec {
     description = "Motif-based sequence analysis tools";
     license = licenses.unfree;
     maintainers = with maintainers; [ gschwartz ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
