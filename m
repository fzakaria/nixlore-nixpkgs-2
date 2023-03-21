From: "deftdawg" <deftdawg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add a new line at the end of the file
Date: Tue, 21 Mar 2023 22:26:59 +0000
Message-ID: <222430.patch.246e48be02d6@nixpkgs.nixlore.dev>
In-Reply-To: <222430@nixpkgs.nixlore.dev>
References: <222430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222430/commits/246e48be02d614f8dc7e679a8976761c4cae2730
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/freecad-realthunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/freecad-realthunder/default.nix b/pkgs/applications/graphics/freecad-realthunder/default.nix
index faba966d4b3e..a7549b0c3429 100644
--- a/pkgs/applications/graphics/freecad-realthunder/default.nix
+++ b/pkgs/applications/graphics/freecad-realthunder/default.nix
@@ -167,4 +167,4 @@ mkDerivation rec {
     maintainers = with maintainers; [ viric gebner AndersonTorres ];
     platforms = platforms.linux;
   };
-}
\ No newline at end of file
+}
