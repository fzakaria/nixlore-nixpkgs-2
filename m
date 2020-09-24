From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] kaddressbook: Build with Qt 5.15
Date: Thu, 24 Sep 2020 14:31:48 +0000
Message-ID: <98657.patch.4a0a4953da01@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657/commits/4a0a4953da0150468428c17e15a07e8086ff7530
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0111d482819a..654117f0fbf0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21329,7 +21329,7 @@ in
           ffmpegthumbs filelight
           granatier gwenview
           k3b
-          kaddressbook kalzium kapptemplate kapman kate katomic
+          kalzium kapptemplate kapman kate katomic
           kblackbox kblocks kbounce
           kcachegrind kcalc kcharselect kcolorchooser
           kdenlive kdf kdialog kdiamond
@@ -21354,8 +21354,8 @@ in
       };
       overrides = {
         inherit (forQt515)
-          akonadi akregator elisa kgpg kitinerary kleopatra kmail kontact
-          korganizer kpkpass;
+          akonadi akregator elisa kaddressbook kgpg kitinerary kleopatra kmail
+          kontact korganizer kpkpass;
       };
       compat = {
         # Okteta was removed from kde applications and will now be released independently
