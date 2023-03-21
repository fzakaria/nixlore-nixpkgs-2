From: "Aroun" <zahrun@murena.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: add indication for the nix option
Date: Tue, 21 Mar 2023 17:26:19 +0000
Message-ID: <222390.patch.25e94e1cd253@nixpkgs.nixlore.dev>
In-Reply-To: <222390@nixpkgs.nixlore.dev>
References: <222390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222390/commits/25e94e1cd253879f054540d60acf6e20cd666a99
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/steam.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/games/steam/steam.nix b/pkgs/games/steam/steam.nix
index 88e2473801a0..13d63117b7f8 100644
--- a/pkgs/games/steam/steam.nix
+++ b/pkgs/games/steam/steam.nix
@@ -41,6 +41,11 @@ in stdenv.mkDerivation {
 
   meta = with lib; {
     description = "A digital distribution platform";
+    longDescription = ''
+      Steam is a video game digital distribution service and storefront from Valve.
+
+      To install on NixOS, please use the option `programs.steam.enable = true`.
+    '';
     homepage = "https://store.steampowered.com/";
     license = licenses.unfreeRedistributable;
     maintainers = with maintainers; [ jagajaga jonringer ];
