From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] kgpg: Build with Qt 5.15
Date: Thu, 24 Sep 2020 14:31:44 +0000
Message-ID: <98657.patch.117cb768dff0@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657/commits/117cb768dff07b43d7508e688a738c9cd12dee26
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c85898c6dc90..5185e945a212 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21335,7 +21335,7 @@ in
           kdenlive kdf kdialog kdiamond
           keditbookmarks
           kfind kfloppy
-          kget kgpg
+          kget
           khelpcenter
           kig kigo killbots kitinerary
           kleopatra klettres klines
@@ -21353,7 +21353,7 @@ in
           yakuake;
       };
       overrides = {
-        inherit (forQt515) akonadi elisa kmail kontact korganizer kpkpass;
+        inherit (forQt515) akonadi elisa kgpg kmail kontact korganizer kpkpass;
       };
       compat = {
         # Okteta was removed from kde applications and will now be released independently
