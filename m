From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libreoffice: use vendored frozen
Date: Wed, 27 Sep 2023 18:18:34 +0000
Message-ID: <257688.patch.31e039f56518@nixpkgs.nixlore.dev>
In-Reply-To: <257688@nixpkgs.nixlore.dev>
References: <257688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257688/commits/31e039f56518d91de56401413d8085f83a7a9fe0
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not packaged in nixpkgs
---
 pkgs/applications/office/libreoffice/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 627d14f6bb78..973f1cd05e93 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -467,6 +467,7 @@ in
     "--without-system-libqxp"
     "--without-system-dragonbox"
     "--without-system-libfixmath"
+    "--without-system-frozen"
     # https://github.com/NixOS/nixpkgs/commit/5c5362427a3fa9aefccfca9e531492a8735d4e6f
     # https://github.com/NixOS/nixpkgs/issues/212556, but we need mdds 2.1 for libreoffice 7.6+
     "--without-system-mdds"
