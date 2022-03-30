From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/78] braincurses: expand platforms to unix
Date: Wed, 30 Mar 2022 05:47:06 +0000
Message-ID: <166371.patch.b64ccddbf043@nixpkgs.nixlore.dev>
In-Reply-To: <166371@nixpkgs.nixlore.dev>
References: <166371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166371/commits/b64ccddbf043bab61a00e4819150def6d2355048
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/braincurses/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/braincurses/default.nix b/pkgs/games/braincurses/default.nix
index f3f862b97ef9..e2f82c93e8aa 100644
--- a/pkgs/games/braincurses/default.nix
+++ b/pkgs/games/braincurses/default.nix
@@ -23,6 +23,6 @@ stdenv.mkDerivation rec {
     description = "A version of the classic game Mastermind";
     license = licenses.gpl2;
     maintainers = with maintainers; [ dotlambda ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
