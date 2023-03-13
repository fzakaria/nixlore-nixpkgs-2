From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deckmaster: add changelog to meta
Date: Mon, 13 Mar 2023 20:23:30 +0000
Message-ID: <221058.patch.440ccc0eb823@nixpkgs.nixlore.dev>
In-Reply-To: <221058@nixpkgs.nixlore.dev>
References: <221058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221058/commits/440ccc0eb823f15132d169dae7f660e04c16e47b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/deckmaster/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/deckmaster/default.nix b/pkgs/applications/misc/deckmaster/default.nix
index e9e18a13570d..773b1b36e514 100644
--- a/pkgs/applications/misc/deckmaster/default.nix
+++ b/pkgs/applications/misc/deckmaster/default.nix
@@ -13,8 +13,8 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "muesli";
     repo = "deckmaster";
-    rev = "v${version}";
-    sha256 = "sha256-1hZ7yAKTvkk20ho+QOqFEtspBvFztAtfmITs2uxhdmQ=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-1hZ7yAKTvkk20ho+QOqFEtspBvFztAtfmITs2uxhdmQ=";
   };
 
   vendorHash = "sha256-d38s5sSvENIou+rlphXIrrOcGOdsvkNaMJlhiXVWN6c=";
@@ -39,6 +39,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "An application to control your Elgato Stream Deck on Linux";
     homepage = "https://github.com/muesli/deckmaster";
+    changelog = "https://github.com/muesli/deckmaster/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ ianmjones ];
     platforms = platforms.linux;
