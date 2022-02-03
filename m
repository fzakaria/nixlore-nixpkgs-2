From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3.pkgs.openpaperwork-gtk: restrict platforms to linux
Date: Thu, 03 Feb 2022 21:48:12 +0000
Message-ID: <158048.patch.486b613c7b83@nixpkgs.nixlore.dev>
In-Reply-To: <158048@nixpkgs.nixlore.dev>
References: <158048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158048/commits/486b613c7b833a1ec9626758d77df1df0a0d3476
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/paperwork/openpaperwork-gtk.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/paperwork/openpaperwork-gtk.nix b/pkgs/applications/office/paperwork/openpaperwork-gtk.nix
index 4ddc0b4e2784..f1eb43dbdbc8 100644
--- a/pkgs/applications/office/paperwork/openpaperwork-gtk.nix
+++ b/pkgs/applications/office/paperwork/openpaperwork-gtk.nix
@@ -49,5 +49,6 @@ buildPythonPackage rec {
     homepage = "https://openpaper.work/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ aszlig symphorien ];
+    platforms = lib.platforms.linux;
   };
 }
