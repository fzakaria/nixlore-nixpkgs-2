From: =?utf-8?q?Yannik_R=C3=B6del?= <hey@yannik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ipe: add mime type to desktop file
Date: Sat, 16 Oct 2021 13:46:36 +0000
Message-ID: <141879.patch.cc62c879ccf1@nixpkgs.nixlore.dev>
In-Reply-To: <141879@nixpkgs.nixlore.dev>
References: <141879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141879/commits/cc62c879ccf1974a3ed1eee6b0c91905a4d5a24d
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/ipe/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/ipe/default.nix b/pkgs/applications/graphics/ipe/default.nix
index b6b36e7e0027..459cc7b040b9 100644
--- a/pkgs/applications/graphics/ipe/default.nix
+++ b/pkgs/applications/graphics/ipe/default.nix
@@ -61,6 +61,7 @@ mkDerivation rec {
         comment = "A drawing editor for creating figures in PDF format";
         exec = "ipe";
         icon = "ipe";
+        mimeType = "text/xml;application/pdf";
         categories = "Graphics;Qt;";
         extraDesktopEntries = {
           StartupWMClass = "ipe";
