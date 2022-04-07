From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelfUnstable: unstable-2022-02-21 -> unstable-2022-03-26
Date: Thu, 07 Apr 2022 02:56:30 +0000
Message-ID: <167627.patch.4dc7f3c6a7b6@nixpkgs.nixlore.dev>
In-Reply-To: <167627@nixpkgs.nixlore.dev>
References: <167627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167627/commits/4dc7f3c6a7b689408269ae9e208f651e6dbd8969
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/patchelf/unstable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/patchelf/unstable.nix b/pkgs/development/tools/misc/patchelf/unstable.nix
index 350424747e88..4e1b8674de5c 100644
--- a/pkgs/development/tools/misc/patchelf/unstable.nix
+++ b/pkgs/development/tools/misc/patchelf/unstable.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "patchelf";
-  version = "unstable-2022-02-21";
+  version = "unstable-2022-03-26";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "patchelf";
-    rev = "a35054504293f9ff64539850d1ed0bfd2f5399f2";
-    sha256 = "sha256-/hD/abmzWSkDhAWPLHiLQQ9cwJF8oFDuovNzRqs3Bho=";
+    rev = "8f5ac59adec499a4cbb871ffe935f944037b8468";
+    sha256 = "sha256-h+jxOfImLuY2lQRLBUrUZ5icU1wmyU14fzuhf/YnWCk=";
   };
 
   # Drop test that fails on musl (?)
