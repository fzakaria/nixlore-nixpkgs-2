From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ArchiSteamFarm: 4.3.1.0 -> 5.0.5.6
Date: Thu, 29 Apr 2021 02:34:00 +0000
Message-ID: <121109.patch.cc6af4be5d3e@nixpkgs.nixlore.dev>
In-Reply-To: <121109@nixpkgs.nixlore.dev>
References: <121109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121109/commits/cc6af4be5d3e6cfca0cad55675a55c8133d95cce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ArchiSteamFarm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
index c753721adbf0..e64838cebc18 100644
--- a/pkgs/applications/misc/ArchiSteamFarm/default.nix
+++ b/pkgs/applications/misc/ArchiSteamFarm/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ArchiSteamFarm";
-  version = "4.3.1.0";
+  version = "5.0.5.6";
 
   src = fetchurl {
     url = "https://github.com/JustArchiNET/ArchiSteamFarm/releases/download/${version}/ASF-generic.zip";
-    sha256 = "1q28byshh4wkfsfdb0sfdqq9a5da9k7i4nagsfpk0fzyajvzd4lx";
+    sha256 = "sha256-Kv7ZBjo4TsQbPPsXrOM486D47UKy9ekQbLeDJkZUTMQ=";
   };
 
   nativeBuildInputs = [ unzip makeWrapper jq ];
