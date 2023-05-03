From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.phonon: unbreak on darwin
Date: Wed, 03 May 2023 19:42:55 +0000
Message-ID: <229734.patch.136ba12619a6@nixpkgs.nixlore.dev>
In-Reply-To: <229734@nixpkgs.nixlore.dev>
References: <229734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229734/commits/136ba12619a6f93d665113dabc641c25ed88ea6b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/phonon/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/phonon/default.nix b/pkgs/development/libraries/phonon/default.nix
index edfc6c7ededb..59d9e19556aa 100644
--- a/pkgs/development/libraries/phonon/default.nix
+++ b/pkgs/development/libraries/phonon/default.nix
@@ -27,7 +27,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl2;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ ttuegel ];
-    broken = stdenv.isDarwin;
   };
 
   src = fetchurl {
