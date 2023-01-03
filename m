From: "Ian McFarlane" <i.mcfarlane2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] rose-pine-gtk: add the-argus as a maintainer
Date: Tue, 03 Jan 2023 17:54:13 +0000
Message-ID: <208903.patch.0d1d1250338f@nixpkgs.nixlore.dev>
In-Reply-To: <208903@nixpkgs.nixlore.dev>
References: <208903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208903/commits/0d1d1250338f28da06b21aada80f6f734d2e99c2
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/rose-pine/default.nix      | 2 +-
 pkgs/data/themes/rose-pine-gtk/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/icons/rose-pine/default.nix b/pkgs/data/icons/rose-pine/default.nix
index 0aee480fb76a..73571a538dc3 100644
--- a/pkgs/data/icons/rose-pine/default.nix
+++ b/pkgs/data/icons/rose-pine/default.nix
@@ -43,6 +43,6 @@ in
       homepage = "https://github.com/rose-pine/gtk";
       license = licenses.gpl3Only;
       platforms = platforms.linux;
-      maintainers = [maintainers.romildo];
+      maintainers = with maintainers; [romildo the-argus];
     };
   }
diff --git a/pkgs/data/themes/rose-pine-gtk/default.nix b/pkgs/data/themes/rose-pine-gtk/default.nix
index 7cbe2d36e192..f40916ff063e 100644
--- a/pkgs/data/themes/rose-pine-gtk/default.nix
+++ b/pkgs/data/themes/rose-pine-gtk/default.nix
@@ -59,6 +59,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/rose-pine/gtk";
     license = licenses.gpl3Only;
     platforms = platforms.linux;
-    maintainers = [ maintainers.romildo ];
+    maintainers = with maintainers; [ romildo the-argus ];
   };
 }
