From: "Krutonium" <PFCKrutonium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faac: Change license to lgpl2Plus
Date: Mon, 11 Apr 2022 10:53:23 +0000
Message-ID: <168260.patch.df6e486badae@nixpkgs.nixlore.dev>
In-Reply-To: <168260@nixpkgs.nixlore.dev>
References: <168260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168260/commits/df6e486badae850d5534fe775b75e8cdab69bf3f
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patents making it non-redistributable expired in 2017, making it distributable.
---
 pkgs/development/libraries/faac/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/faac/default.nix b/pkgs/development/libraries/faac/default.nix
index dbc56572d537..16f39bcd7356 100644
--- a/pkgs/development/libraries/faac/default.nix
+++ b/pkgs/development/libraries/faac/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Open source MPEG-4 and MPEG-2 AAC encoder";
-    license     = licenses.unfreeRedistributable;
+    license     = licenses.lgpl2Plus;
     maintainers = with maintainers; [ codyopel ];
     platforms   = platforms.all;
   };
