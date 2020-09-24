From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] kitinerary: Build with Qt 5.15
Date: Thu, 24 Sep 2020 14:31:46 +0000
Message-ID: <98657.patch.f099c42a82ff@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657/commits/f099c42a82ff700a5c852d945fa1f92f56a065dd
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ae3125477ea..301d65d5879c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21337,7 +21337,7 @@ in
           kfind kfloppy
           kget
           khelpcenter
-          kig kigo killbots kitinerary
+          kig kigo killbots
           klettres klines
           kmag kmines kmix kmplot
           knavalbattle knetwalk knights
@@ -21354,7 +21354,8 @@ in
       };
       overrides = {
         inherit (forQt515)
-          akonadi elisa kgpg kleopatra kmail kontact korganizer kpkpass;
+          akonadi elisa kgpg kitinerary kleopatra kmail kontact korganizer
+          kpkpass;
       };
       compat = {
         # Okteta was removed from kde applications and will now be released independently
