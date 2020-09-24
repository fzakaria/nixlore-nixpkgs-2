From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] minuet: Build with Qt 5.15
Date: Thu, 24 Sep 2020 14:31:49 +0000
Message-ID: <98657.patch.5d9aebd76bc6@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657/commits/5d9aebd76bc641279aa65ddc5bacb71b6e5d408a
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 654117f0fbf0..6eca338d83b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21346,7 +21346,7 @@ in
           kshisen ksquares ksystemlog
           kteatime ktimer ktouch kturtle
           kwalletmanager kwave
-          marble minuet
+          marble
           okular
           picmi
           spectacle
@@ -21355,7 +21355,7 @@ in
       overrides = {
         inherit (forQt515)
           akonadi akregator elisa kaddressbook kgpg kitinerary kleopatra kmail
-          kontact korganizer kpkpass;
+          kontact korganizer kpkpass minuet;
       };
       compat = {
         # Okteta was removed from kde applications and will now be released independently
