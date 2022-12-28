From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jumpy: remove duplicate build inputs
Date: Wed, 28 Dec 2022 00:30:17 +0000
Message-ID: <208041.patch.8e311bfac4f4@nixpkgs.nixlore.dev>
In-Reply-To: <208041@nixpkgs.nixlore.dev>
References: <208041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208041/commits/8e311bfac4f46758e037b3c58333e8a13e782614
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/jumpy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/jumpy/default.nix b/pkgs/games/jumpy/default.nix
index 332db4a7a0fe..6d05cc48270f 100644
--- a/pkgs/games/jumpy/default.nix
+++ b/pkgs/games/jumpy/default.nix
@@ -41,7 +41,6 @@ rustPlatform.buildRustPackage rec {
     xorg.libX11
     xorg.libXcursor
     xorg.libXi
-    xorg.libXi
     xorg.libXrandr
   ] ++ lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.Cocoa
