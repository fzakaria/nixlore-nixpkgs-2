From: "Thomas Tuegel" <thomas.tuegel@runtimeverification.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] mkLibsForQt5: import more libraries from kdeApplications
Date: Thu, 24 Sep 2020 14:31:38 +0000
Message-ID: <98657.patch.e36eae29fca8@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657/commits/e36eae29fca82224fee3422a4d5c330c7f8371bf
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a91df57f0031..559d513b76cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14890,7 +14890,15 @@ in
     ### KDE APPLICATIONS
 
     inherit (kdeApplications.override { libsForQt5 = self; })
-      libkdcraw libkexiv2 libkipi libkomparediff2 libksane;
+      akonadi-calendar akonadi-contacts akonadi-import-wizard akonadi-mime
+      akonadi-notes akonadi-search baloo-widgets calendarsupport eventviews
+      grantleetheme incidenceeditor kalarmcal kcalutils kdegraphics-mobipocket
+      kdepim-addons kdepim-apps-libs kdepim-runtime kidentitymanagement kimap
+      kipi-plugins kitinerary kldap kmail-account-wizard kmailtransport kmbox
+      kmime kontactinterface kpimtextedit kpkpass kqtquickcharts ksmtp ktnef
+      libgravatar libkcddb libkdcraw libkdegames libkdepim libkexiv2 libkgapi
+      libkipi libkleo libkmahjongg libkomparediff2 libksane libksieve mailcommon
+      mailimporter messagelib pim-sieve-editor pimcommon;
 
     ### LIBRARIES
 
