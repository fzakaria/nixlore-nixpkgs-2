From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdenetworking-filesharing: move to top level
Date: Sun, 04 Oct 2020 10:49:09 +0000
Message-ID: <99542.patch.10f69167e24e@nixpkgs.nixlore.dev>
In-Reply-To: <99542@nixpkgs.nixlore.dev>
References: <99542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99542/commits/10f69167e24e61791230c79b0e5c7788a628eda9
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25733de851c4..da0d5d54705b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21336,7 +21336,7 @@ in
           kalzium kapptemplate kapman kate katomic
           kblackbox kblocks kbounce
           kcachegrind kcalc kcharselect kcolorchooser
-          kdenlive kdf kdialog kdiamond
+          kdenetwork-filesharing kdenlive kdf kdialog kdiamond
           keditbookmarks
           kfind kfloppy
           kget
@@ -21380,7 +21380,7 @@ in
     kaddressbook kalzium kapptemplate kapman kate katomic
     kblackbox kblocks kbounce
     kcachegrind kcalc kcharselect kcolorchooser
-    kdenlive kdf kdialog kdiamond
+    kdenetwork-filesharing kdenlive kdf kdialog kdiamond
     keditbookmarks
     kfind kfloppy
     kget kgpg
