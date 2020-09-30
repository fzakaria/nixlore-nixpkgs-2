From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdeApplications: expose missing packages
Date: Wed, 30 Sep 2020 03:15:14 +0000
Message-ID: <99139.patch.30f2e931a1de@nixpkgs.nixlore.dev>
In-Reply-To: <99139@nixpkgs.nixlore.dev>
References: <99139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99139/commits/30f2e931a1debf6f02d9681abeab649933029fd3
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 912f2585a1cf..1977182ce393 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14899,7 +14899,8 @@ in
       kmime kontactinterface kpimtextedit kpkpass kqtquickcharts ksmtp ktnef
       libgravatar libkcddb libkdcraw libkdegames libkdepim libkexiv2 libkgapi
       libkipi libkleo libkmahjongg libkomparediff2 libksane libksieve mailcommon
-      mailimporter messagelib pim-sieve-editor pimcommon;
+      mailimporter messagelib pim-sieve-editor pimcommon kdegraphics-thumbnailers
+      kio-extras print-manager;
 
     ### LIBRARIES
 
@@ -21324,7 +21325,7 @@ in
         inherit (forQt512)
           ark
           bomber bovo
-          dolphin dragon
+          dolphin dolphin-plugins dragon
           ffmpegthumbs filelight
           granatier gwenview
           k3b
