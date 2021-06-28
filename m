From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Remove unnecessary comment and module.
Date: Mon, 28 Jun 2021 19:33:40 +0000
Message-ID: <128541.patch.0a1cbb888e23@nixpkgs.nixlore.dev>
In-Reply-To: <128541@nixpkgs.nixlore.dev>
References: <128541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128541/commits/0a1cbb888e238a2343a7f0204d2382ac51615262
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/citra/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
index 0df31e862deb..648f9f658d9a 100644
--- a/pkgs/misc/emulators/citra/default.nix
+++ b/pkgs/misc/emulators/citra/default.nix
@@ -1,10 +1,9 @@
-{ mkDerivation, lib, fetchgit, cmake, SDL2, qtbase, qtmultimedia, boost, fetchFromGitHub  }:
+{ mkDerivation, lib, cmake, SDL2, qtbase, qtmultimedia, boost, fetchFromGitHub  }:
 
 mkDerivation {
   pname = "citra";
   version = "2021-07-01";
 
-  # Submodules
   src = fetchFromGitHub {
     owner = "citra-emu";
     repo = "citra";
