From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] akregator: Build with Qt 5.15
Date: Thu, 24 Sep 2020 14:31:47 +0000
Message-ID: <98657.patch.f39b9bba74d8@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657/commits/f39b9bba74d8c42e3c1dd0d08c4bab4931a339f0
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 301d65d5879c..0111d482819a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21323,7 +21323,7 @@ in
         };
       default = {
         inherit (forQt512)
-          akregator ark
+          ark
           bomber bovo
           dolphin dragon
           ffmpegthumbs filelight
@@ -21354,8 +21354,8 @@ in
       };
       overrides = {
         inherit (forQt515)
-          akonadi elisa kgpg kitinerary kleopatra kmail kontact korganizer
-          kpkpass;
+          akonadi akregator elisa kgpg kitinerary kleopatra kmail kontact
+          korganizer kpkpass;
       };
       compat = {
         # Okteta was removed from kde applications and will now be released independently
