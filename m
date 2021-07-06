From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] the-powder-toy: add mainProgram
Date: Tue, 06 Jul 2021 05:41:19 +0000
Message-ID: <129401.patch.6154b83a93b4@nixpkgs.nixlore.dev>
In-Reply-To: <129401@nixpkgs.nixlore.dev>
References: <129401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129401/commits/6154b83a93b4d5851fb116adfb2bcfdce4b51ae2
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/the-powder-toy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/the-powder-toy/default.nix b/pkgs/games/the-powder-toy/default.nix
index 5d240a9fe91b..11fadcb04c9f 100644
--- a/pkgs/games/the-powder-toy/default.nix
+++ b/pkgs/games/the-powder-toy/default.nix
@@ -31,5 +31,6 @@ stdenv.mkDerivation rec {
     platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
     license = licenses.gpl3;
     maintainers = with maintainers; [ abbradar siraben ];
+    mainProgram = "powder";
   };
 }
