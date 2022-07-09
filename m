From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] offpunk: remove unused argument `testVersion`
Date: Sat, 09 Jul 2022 16:34:02 +0000
Message-ID: <180871.patch.a88f7d2f4fe6@nixpkgs.nixlore.dev>
In-Reply-To: <180871@nixpkgs.nixlore.dev>
References: <180871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180871/commits/a88f7d2f4fe66a093aed598f0595a2570e2ba914
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/offpunk/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/offpunk/default.nix b/pkgs/applications/networking/browsers/offpunk/default.nix
index dcfe1d4b6570..c3e73e18de0c 100644
--- a/pkgs/applications/networking/browsers/offpunk/default.nix
+++ b/pkgs/applications/networking/browsers/offpunk/default.nix
@@ -7,7 +7,6 @@
   python3,
   ripgrep,
   stdenv,
-  testVersion,
   timg,
   xdg-utils,
   xsel,
