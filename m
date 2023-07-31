From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] skhd: add khaneliman as maintainer
Date: Mon, 31 Jul 2023 02:37:13 +0000
Message-ID: <246285.patch.95c394669283@nixpkgs.nixlore.dev>
In-Reply-To: <246285@nixpkgs.nixlore.dev>
References: <246285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246285/commits/95c3946692836205b2a5d26f6d06a6f1611034d4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/skhd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/skhd/default.nix b/pkgs/os-specific/darwin/skhd/default.nix
index ad33cf713d0c..bfd1e5d80477 100644
--- a/pkgs/os-specific/darwin/skhd/default.nix
+++ b/pkgs/os-specific/darwin/skhd/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     description = "Simple hotkey daemon for macOS";
     homepage = "https://github.com/koekeishiya/skhd";
     platforms = platforms.darwin;
-    maintainers = with maintainers; [ cmacrae lnl7 periklis ];
+    maintainers = with maintainers; [ cmacrae lnl7 periklis khaneliman];
     license = licenses.mit;
   };
 }
