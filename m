From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] kleopatra: Build with Qt 5.15
Date: Thu, 24 Sep 2020 14:31:45 +0000
Message-ID: <98657.patch.656f39417fc7@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657/commits/656f39417fc7ff488661a6ea25b0aaf22dd662f3
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5185e945a212..2ae3125477ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21338,7 +21338,7 @@ in
           kget
           khelpcenter
           kig kigo killbots kitinerary
-          kleopatra klettres klines
+          klettres klines
           kmag kmines kmix kmplot
           knavalbattle knetwalk knights
           kollision kolourpaint kompare konsole
@@ -21353,7 +21353,8 @@ in
           yakuake;
       };
       overrides = {
-        inherit (forQt515) akonadi elisa kgpg kmail kontact korganizer kpkpass;
+        inherit (forQt515)
+          akonadi elisa kgpg kleopatra kmail kontact korganizer kpkpass;
       };
       compat = {
         # Okteta was removed from kde applications and will now be released independently
