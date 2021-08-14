From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ArchiSteamFarm: 4.3.1.0 -> 5.1.2.4
Date: Sat, 14 Aug 2021 02:11:27 +0000
Message-ID: <133867.patch.eeeeb8c53c82@nixpkgs.nixlore.dev>
In-Reply-To: <133867@nixpkgs.nixlore.dev>
References: <133867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133867/commits/eeeeb8c53c826c3331b7c7b1a00f73c30ca5b042
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ArchiSteamFarm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
index cc6b1eab5de4..0c2ef3ed69c7 100644
--- a/pkgs/applications/misc/ArchiSteamFarm/default.nix
+++ b/pkgs/applications/misc/ArchiSteamFarm/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ArchiSteamFarm";
-  version = "4.3.1.0";
+  version = "5.1.2.4";
 
   src = fetchurl {
     url = "https://github.com/JustArchiNET/ArchiSteamFarm/releases/download/${version}/ASF-generic.zip";
-    sha256 = "1q28byshh4wkfsfdb0sfdqq9a5da9k7i4nagsfpk0fzyajvzd4lx";
+    sha256 = "sha256-2vYEyzb6fT2V8EywwP3lpRdsy+E2sL6FLaCitTx3VTw=";
   };
 
   nativeBuildInputs = [ unzip makeWrapper jq ];
