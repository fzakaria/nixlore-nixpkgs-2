From: "Chris Montgomery" <chris@cdom.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] iosevka-bin: add @montchr as maintainer
Date: Mon, 28 Nov 2022 09:28:55 +0000
Message-ID: <203426.patch.4cb7fffa6e88@nixpkgs.nixlore.dev>
In-Reply-To: <203426@nixpkgs.nixlore.dev>
References: <203426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203426/commits/4cb7fffa6e8823563c2f4408201b57af5b9aa9ef
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iosevka/bin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/fonts/iosevka/bin.nix b/pkgs/data/fonts/iosevka/bin.nix
index 5544e846475b..0eabedc7c0bb 100644
--- a/pkgs/data/fonts/iosevka/bin.nix
+++ b/pkgs/data/fonts/iosevka/bin.nix
@@ -34,6 +34,7 @@ in stdenv.mkDerivation rec {
     inherit (iosevka.meta) homepage downloadPage description license platforms;
     maintainers = with lib.maintainers; [
       cstrahan
+      montchr
     ];
   };
 
