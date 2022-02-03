From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3.pkgs.openpaperwork-core: restrict platforms to linux
Date: Thu, 03 Feb 2022 21:48:11 +0000
Message-ID: <158048.patch.abeeba16e7c2@nixpkgs.nixlore.dev>
In-Reply-To: <158048@nixpkgs.nixlore.dev>
References: <158048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158048/commits/abeeba16e7c2bf4765a40999b240d6bc2e872032
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/paperwork/openpaperwork-core.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/paperwork/openpaperwork-core.nix b/pkgs/applications/office/paperwork/openpaperwork-core.nix
index 9b6f352d97ac..8f08b56d4d5b 100644
--- a/pkgs/applications/office/paperwork/openpaperwork-core.nix
+++ b/pkgs/applications/office/paperwork/openpaperwork-core.nix
@@ -39,5 +39,6 @@ buildPythonPackage rec {
     homepage = "https://openpaper.work/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ aszlig symphorien ];
+    platforms = lib.platforms.linux;
   };
 }
