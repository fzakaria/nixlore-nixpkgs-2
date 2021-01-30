From: "Dave Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/perkeep/default.nix
Date: Sat, 30 Jan 2021 05:17:41 +0000
Message-ID: <111262.patch.e445d242fb7b@nixpkgs.nixlore.dev>
In-Reply-To: <111262@nixpkgs.nixlore.dev>
References: <111262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111262/commits/e445d242fb7b481975bd083c402245c1f5403c82
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/perkeep/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/perkeep/default.nix b/pkgs/applications/misc/perkeep/default.nix
index e7a09d280df7..2b14079ae609 100644
--- a/pkgs/applications/misc/perkeep/default.nix
+++ b/pkgs/applications/misc/perkeep/default.nix
@@ -55,6 +55,5 @@ in buildGoModule rec {
     homepage = "https://perkeep.org";
     license = licenses.asl20;
     maintainers = with maintainers; [ cstrahan danderson kalbasit ];
-    platforms = platforms.unix;
   };
 }
