From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] joypixels: Drop dash from nixos endpoint url
Date: Fri, 07 Aug 2020 20:20:23 +0000
Message-ID: <94892.patch.ca61c6738109@nixpkgs.nixlore.dev>
In-Reply-To: <94892@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892/commits/ca61c673810913b48cb7cd1b78fddf8f8b3ea041
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The url was changed on request.
---
 pkgs/data/fonts/joypixels/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
index ab05cee885da..64d5973710a4 100644
--- a/pkgs/data/fonts/joypixels/default.nix
+++ b/pkgs/data/fonts/joypixels/default.nix
@@ -13,7 +13,7 @@ let inherit (stdenv.hostPlatform.parsed) kernel;
         name = "joypixels-apple-color-emoji.ttc";
       };
     }.${kernel.name} or rec {
-        systemTag = "nix-os";
+        systemTag = "nixos";
         capitalized = "NixOS";
         ext = "ttf";
         fontFile = "joypixels-android.ttf";
