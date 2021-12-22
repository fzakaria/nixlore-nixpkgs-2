From: "uakci" <uakci@uakci.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add uakci
Date: Wed, 22 Dec 2021 07:58:04 +0000
Message-ID: <151705.patch.6c5a2b69b459@nixpkgs.nixlore.dev>
In-Reply-To: <151705@nixpkgs.nixlore.dev>
References: <151705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151705/commits/6c5a2b69b459786834d893986a7ecf201ce92138
X-GitHub-Login: este-rs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 | 6 ++++++
 pkgs/data/fonts/mplus-outline-fonts/default.nix | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4a66ffa1eafb..e5a755c069e8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12765,6 +12765,12 @@
     githubId = 1983821;
     name = "Eric Wolf";
   };
+  uakci = {
+    name = "uakci";
+    email = "uakci@uakci.pl";
+    github = "uakci";
+    githubId = 6961268;
+  };
   udono = {
     email = "udono@virtual-things.biz";
     github = "udono";
diff --git a/pkgs/data/fonts/mplus-outline-fonts/default.nix b/pkgs/data/fonts/mplus-outline-fonts/default.nix
index b99d984d30cb..d9cfadd5f088 100644
--- a/pkgs/data/fonts/mplus-outline-fonts/default.nix
+++ b/pkgs/data/fonts/mplus-outline-fonts/default.nix
@@ -15,7 +15,7 @@ in {
     meta = with lib; {
       description = "M+ Outline Fonts (legacy OSDN release)";
       homepage = "https://mplus-fonts.osdn.jp";
-      maintainers = with maintainers; [ henrytill ];
+      maintainers = with maintainers; [ henrytill uakci ];
       platforms = platforms.all;
       license = licenses.mit;
     };
@@ -37,7 +37,7 @@ in {
     meta = with lib; {
       description = "M+ Outline Fonts (GitHub release)";
       homepage = "https://mplusfonts.github.io";
-      maintainers = with maintainers; [ henrytill ];
+      maintainers = with maintainers; [ henrytill uakci ];
       platforms = platforms.all;
       license = licenses.ofl;
     };
