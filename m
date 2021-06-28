From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] citra 2021-06-22 -> 2021-07-01.
Date: Mon, 28 Jun 2021 19:33:39 +0000
Message-ID: <128541.patch.26eb8b5c7025@nixpkgs.nixlore.dev>
In-Reply-To: <128541@nixpkgs.nixlore.dev>
References: <128541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128541/commits/26eb8b5c7025a63d51cc33d45978b90e577db745
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/citra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
index 470e0471c470..0df31e862deb 100644
--- a/pkgs/misc/emulators/citra/default.nix
+++ b/pkgs/misc/emulators/citra/default.nix
@@ -2,14 +2,14 @@
 
 mkDerivation {
   pname = "citra";
-  version = "2021-06-22";
+  version = "2021-07-01";
 
   # Submodules
   src = fetchFromGitHub {
     owner = "citra-emu";
     repo = "citra";
     rev = "afed4953bccfb9b39558cf196492c2558ca1f109";
-    sha256 = "0rgwv5cabd6kkfbsak3fwbx7skkg0x31z4qs4c6afd6y4hda1vxv";
+    sha256 = "11sicbgxa54wwj3jrklprqiznpxjqmxrymz23lvccyybq3pnmfqj";
     fetchSubmodules = true;
   };
 
