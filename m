From: "kunny" <97749920+bigshaq9999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Removed myself from maintainers
Date: Thu, 24 Nov 2022 17:04:38 +0000
Message-ID: <202706.patch.c0492c5ae582@nixpkgs.nixlore.dev>
In-Reply-To: <202706@nixpkgs.nixlore.dev>
References: <202706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202706/commits/c0492c5ae5829947ab18e910b525f82658b796b9
X-GitHub-Login: nanachi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix b/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
index 62189c81ab93..de2bbde09b4e 100644
--- a/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
+++ b/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/jmattheis/gruvbox-dark-gtk";
     license = licenses.gpl3Only;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ nomisiv bigshaq9999 ];
+    maintainers = [ maintainers.nomisiv ];
   };
 }
