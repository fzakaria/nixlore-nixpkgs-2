From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] elisa: Build with Qt 5.15
Date: Thu, 24 Sep 2020 14:31:43 +0000
Message-ID: <98657.patch.bf86b8f81c3c@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657/commits/bf86b8f81c3c7e0c869aa4f02259245b21f78ad5
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d35999e3130..c85898c6dc90 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21326,7 +21326,6 @@ in
           akregator ark
           bomber bovo
           dolphin dragon
-          elisa
           ffmpegthumbs filelight
           granatier gwenview
           k3b
@@ -21354,7 +21353,7 @@ in
           yakuake;
       };
       overrides = {
-        inherit (forQt515) akonadi kmail kontact korganizer kpkpass;
+        inherit (forQt515) akonadi elisa kmail kontact korganizer kpkpass;
       };
       compat = {
         # Okteta was removed from kde applications and will now be released independently
