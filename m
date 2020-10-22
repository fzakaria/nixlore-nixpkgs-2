From: "Stefan Schroeder" <ondekoza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Add new meta-attribute for screenshots.
Date: Thu, 22 Oct 2020 21:46:48 +0000
Message-ID: <101417.patch.f8a6d2f896f4@nixpkgs.nixlore.dev>
In-Reply-To: <101417@nixpkgs.nixlore.dev>
References: <101417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101417/commits/f8a6d2f896f4279450b91dbee823667d50420f73
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to https://github.com/NixOS/nixos-search/issues/211
---
 pkgs/games/pingus/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/pingus/default.nix b/pkgs/games/pingus/default.nix
index 81e22b90e97f..dfdf00edf8c1 100644
--- a/pkgs/games/pingus/default.nix
+++ b/pkgs/games/pingus/default.nix
@@ -18,5 +18,7 @@ stdenv.mkDerivation rec {
     platforms = stdenv.lib.platforms.linux;
     maintainers = [stdenv.lib.maintainers.raskin];
     license = stdenv.lib.licenses.gpl3;
+    screenshotThumb = "https://screenshots.debian.net/thumbnail/pingus";
+    screenshotLarge = "https://screenshots.debian.net/screenshot/pingus";
   };
 }
