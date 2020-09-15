From: "Anish Lakhwara" <anish@lakhwara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] update: add myself as maintainer
Date: Tue, 15 Sep 2020 09:09:23 +0000
Message-ID: <98038.patch.b23f6e3ecc73@nixpkgs.nixlore.dev>
In-Reply-To: <98038@nixpkgs.nixlore.dev>
References: <98038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98038/commits/b23f6e3ecc73fe5a7791852568dd6c9c3a67481e
X-GitHub-Login: Chickensoupwithrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                       | 6 ++++++
 pkgs/desktops/gnome-3/extensions/switcher/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 80a88a2cd3ff..695bdd097815 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9604,4 +9604,10 @@
       fingerprint = "F1C5 760E 45B9 9A44 72E9  6BFB D65C 9AFB 4C22 4DA3";
     }];
   };
+  chickensoupwithrice = {
+    name = "Anish Lakhwara";
+    email = "anish@lakhwara.com";
+    github = "chickensoupwithrice";
+    githubId = 22575913;
+  };
 }
diff --git a/pkgs/desktops/gnome-3/extensions/switcher/default.nix b/pkgs/desktops/gnome-3/extensions/switcher/default.nix
index 5d60151468bb..b5a656446e69 100644
--- a/pkgs/desktops/gnome-3/extensions/switcher/default.nix
+++ b/pkgs/desktops/gnome-3/extensions/switcher/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     description =
       "GNOME Shell extension to switch windows or launch applications quickly by typing";
     license = licenses.gpl3Plus;
-    #maintainers = with maintainers; [ chickensoupwithrice ];
+    maintainers = with maintainers; [ chickensoupwithrice ];
     homepage = "https://github.com/daniellandau/switcher";
   };
 }
