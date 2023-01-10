From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] resholve: remove openssl from python27
Date: Tue, 10 Jan 2023 18:24:21 +0000
Message-ID: <210078.patch.e13660c50c1f@nixpkgs.nixlore.dev>
In-Reply-To: <210078@nixpkgs.nixlore.dev>
References: <210078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210078/commits/e13660c50c1f8e76158dff19602206a67806db04
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
index f2db31c351ad..b90a65c06ed1 100644
--- a/pkgs/development/misc/resholve/default.nix
+++ b/pkgs/development/misc/resholve/default.nix
@@ -16,6 +16,7 @@ let
     self = python27';
     pkgsBuildHost = pkgsBuildHost // { python27 = python27'; };
     # strip down that python version as much as possible
+    openssl = null;
     bzip2 = null;
     readline = null;
     ncurses = null;
