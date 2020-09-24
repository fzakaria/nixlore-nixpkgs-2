From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] kdewebkit: build with all available Qt versions
Date: Thu, 24 Sep 2020 14:31:56 +0000
Message-ID: <98657.patch.9f34e6315859@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657/commits/9f34e63158596017cfecdfcf2d5184548b709abf
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f09eb6ce5283..102dae890538 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14872,15 +14872,15 @@ in
       attica baloo bluez-qt kactivities kactivities-stats karchive kauth
       kbookmarks kcmutils kcalendarcore kcodecs kcompletion kconfig
       kconfigwidgets kcoreaddons kcrash kdav kdbusaddons kdeclarative
-      kdelibs4support kdesignerplugin kdnssd kdoctools kemoticons kfilemetadata
-      kglobalaccel kguiaddons khtml ki18n kiconthemes kidletime kimageformats
-      kio kitemmodels kitemviews kjobwidgets kjs kjsembed kmediaplayer knewstuff
-      knotifications knotifyconfig kpackage kparts kpeople kplotting kpty kross
-      krunner kservice ktexteditor ktextwidgets kunitconversion kwallet kwayland
-      kwidgetsaddons kwindowsystem kxmlgui kxmlrpcclient modemmanager-qt
-      networkmanager-qt plasma-framework prison qqc2-desktop-style solid sonnet
-      syntax-highlighting syndication threadweaver kirigami2 kholidays kpurpose
-      kcontacts kquickcharts;
+      kdelibs4support kdesignerplugin kdewebkit kdnssd kdoctools kemoticons
+      kfilemetadata kglobalaccel kguiaddons khtml ki18n kiconthemes kidletime
+      kimageformats kio kitemmodels kitemviews kjobwidgets kjs kjsembed
+      kmediaplayer knewstuff knotifications knotifyconfig kpackage kparts
+      kpeople kplotting kpty kross krunner kservice ktexteditor ktextwidgets
+      kunitconversion kwallet kwayland kwidgetsaddons kwindowsystem kxmlgui
+      kxmlrpcclient modemmanager-qt networkmanager-qt plasma-framework prison
+      qqc2-desktop-style solid sonnet syntax-highlighting syndication
+      threadweaver kirigami2 kholidays kpurpose kcontacts kquickcharts;
 
     ### KDE PLASMA 5
 
