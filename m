From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libsForQt5.mauiPackages.shelf: depends on mauikit-documents
Date: Thu, 31 Aug 2023 09:12:42 +0000
Message-ID: <252528.patch.d50af9050e71@nixpkgs.nixlore.dev>
In-Reply-To: <252528@nixpkgs.nixlore.dev>
References: <252528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252528/commits/d50af9050e71d04ef8c75147ca7950a8cc11cc3f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it fails to launch with

    qrc:/views/Viewer/Viewer.qml:8:1: module "org.mauikit.documents" is not installed
---
 pkgs/applications/maui/shelf.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/maui/shelf.nix b/pkgs/applications/maui/shelf.nix
index 3942b9a34d6a1..3ac804512531d 100644
--- a/pkgs/applications/maui/shelf.nix
+++ b/pkgs/applications/maui/shelf.nix
@@ -9,6 +9,7 @@
 , kio
 , kirigami2
 , mauikit
+, mauikit-documents
 , mauikit-filebrowsing
 , mauikit-texteditor
 , qtmultimedia
@@ -32,6 +33,7 @@ mkDerivation {
     kio
     kirigami2
     mauikit
+    mauikit-documents
     mauikit-filebrowsing
     mauikit-texteditor
     qtmultimedia
