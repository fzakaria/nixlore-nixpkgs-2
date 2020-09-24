From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] kwave: Build with Qt 5.15
Date: Thu, 24 Sep 2020 14:31:50 +0000
Message-ID: <98657.patch.7495ade57e27@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657/commits/7495ade57e2727f5148fc8b29d22c8fed8c89a28
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6eca338d83b5..deea090a246c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21345,7 +21345,7 @@ in
           krdc kreversi krfb
           kshisen ksquares ksystemlog
           kteatime ktimer ktouch kturtle
-          kwalletmanager kwave
+          kwalletmanager
           marble
           okular
           picmi
@@ -21355,7 +21355,7 @@ in
       overrides = {
         inherit (forQt515)
           akonadi akregator elisa kaddressbook kgpg kitinerary kleopatra kmail
-          kontact korganizer kpkpass minuet;
+          kontact korganizer kpkpass kwave minuet;
       };
       compat = {
         # Okteta was removed from kde applications and will now be released independently
