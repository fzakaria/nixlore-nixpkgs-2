From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] gnome.gnome-dictionary: add darwin support
Date: Sun, 18 Dec 2022 21:52:25 +0000
Message-ID: <206771.patch.b7e6bfac77a0@nixpkgs.nixlore.dev>
In-Reply-To: <206771@nixpkgs.nixlore.dev>
References: <206771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206771/commits/b7e6bfac77a0d16096ce512549fdba452c58e80f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/core/gnome-dictionary/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/core/gnome-dictionary/default.nix b/pkgs/desktops/gnome/core/gnome-dictionary/default.nix
index 6cdb8831c48f..ebd9b58fd96a 100644
--- a/pkgs/desktops/gnome/core/gnome-dictionary/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-dictionary/default.nix
@@ -80,6 +80,6 @@ stdenv.mkDerivation rec {
     description = "Dictionary is the GNOME application to look up definitions";
     maintainers = teams.gnome.members;
     license = licenses.gpl2;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
