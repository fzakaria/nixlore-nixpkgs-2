From: "George Thomas" <georgefsthomas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix hash
Date: Fri, 12 Nov 2021 23:44:24 +0000
Message-ID: <145702.patch.523b833052d8@nixpkgs.nixlore.dev>
In-Reply-To: <145702@nixpkgs.nixlore.dev>
References: <145702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145702/commits/523b833052d8de179832b6fcb5c4f00dcf1c5fe3
X-GitHub-Login: georgefst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/droopy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/droopy/default.nix b/pkgs/applications/networking/droopy/default.nix
index 60f0a26ebd87..7b1debe8cf8c 100644
--- a/pkgs/applications/networking/droopy/default.nix
+++ b/pkgs/applications/networking/droopy/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
     })
     (pkgs.fetchpatch {
       url = "https://patch-diff.githubusercontent.com/raw/stackp/Droopy/pull/31.patch";
-      sha256 = "1dn8wym9378d8kiz32snvl6cksp7ydrg0c5pgm2mp46nmnz45r6i";
+      sha256 = "1ig054rxn5r0ph4w4fhmrxlh158c97iqqc7dbnc819adn9nw96l5";
     })
   ];
 
