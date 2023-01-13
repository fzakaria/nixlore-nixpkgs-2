From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] arduino-language-server: fix typo
Date: Fri, 13 Jan 2023 20:28:29 +0000
Message-ID: <210574.patch.391d0cfb9622@nixpkgs.nixlore.dev>
In-Reply-To: <210574@nixpkgs.nixlore.dev>
References: <210574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210574/commits/391d0cfb9622b95d64813746f6054651a6c342a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../embedded/arduino/arduino-language-server/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/embedded/arduino/arduino-language-server/default.nix b/pkgs/development/embedded/arduino/arduino-language-server/default.nix
index 61be34abf94e..da3d1e7e7c60 100644
--- a/pkgs/development/embedded/arduino/arduino-language-server/default.nix
+++ b/pkgs/development/embedded/arduino/arduino-language-server/default.nix
@@ -33,7 +33,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "An Arduino Language Server based on Clangd to Arduino code autocompletion";
     homepage = "https://github.com/arduino/arduino-language-server";
-    changelog = "https://github.com/arduino/arduino-language-server/releases/tag/${version}":
+    changelog = "https://github.com/arduino/arduino-language-server/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ BattleCh1cken ];
   };
