From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] toshiba/swanky: fix eval
Date: Sat, 20 Jun 2020 11:12:02 +0000
Message-ID: <91160.patch.23e4b913d35d@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/23e4b913d35dc6132a23986817836f82ee20070d
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 toshiba/swanky/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/toshiba/swanky/default.nix b/toshiba/swanky/default.nix
index c46ed6c8daa6..9504d147db00 100644
--- a/toshiba/swanky/default.nix
+++ b/toshiba/swanky/default.nix
@@ -1,7 +1,7 @@
-with pkgs;
+{ lib, pkgs, ... }:
 
 let
-  ucm = fetchzip {
+  ucm = pkgs.fetchzip {
     url = "https://github.com/plbossart/UCM/archive/2050ca78a4d1a853d1ba050b591f42e6f97adfc0.tar.gz";
     sha256 = "1rs4mpz3b965nmz0yhy6j4ga3fdz320qnpkd7d61nvpv9c3i6zwj";
   };
