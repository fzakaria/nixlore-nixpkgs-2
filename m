From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ArchiSteamFarm: 4.3.1.0 -> 5.0.6.6
Date: Wed, 19 May 2021 02:05:24 +0000
Message-ID: <123610.patch.8a4bd4594c44@nixpkgs.nixlore.dev>
In-Reply-To: <123610@nixpkgs.nixlore.dev>
References: <123610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123610/commits/8a4bd4594c44ad42f14cbc1cf8f6dd43910b6f01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ArchiSteamFarm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
index cc6b1eab5de4..5857e34c08cd 100644
--- a/pkgs/applications/misc/ArchiSteamFarm/default.nix
+++ b/pkgs/applications/misc/ArchiSteamFarm/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ArchiSteamFarm";
-  version = "4.3.1.0";
+  version = "5.0.6.6";
 
   src = fetchurl {
     url = "https://github.com/JustArchiNET/ArchiSteamFarm/releases/download/${version}/ASF-generic.zip";
-    sha256 = "1q28byshh4wkfsfdb0sfdqq9a5da9k7i4nagsfpk0fzyajvzd4lx";
+    sha256 = "sha256-6TufXwDzND55WoLDJLnTId/7xkQui6eodyml70zoitA=";
   };
 
   nativeBuildInputs = [ unzip makeWrapper jq ];
