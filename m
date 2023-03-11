From: "aktaboot" <aktaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] super-productivity: 7.12.2 -> 7.13.1
Date: Sat, 11 Mar 2023 10:39:06 +0000
Message-ID: <220634.patch.62d63b478be8@nixpkgs.nixlore.dev>
In-Reply-To: <220634@nixpkgs.nixlore.dev>
References: <220634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220634/commits/62d63b478be8abf2f252eda81026756409ab45c5
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/super-productivity/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/super-productivity/default.nix b/pkgs/applications/office/super-productivity/default.nix
index 9b7c58ef5c93..6627bfc4c4fb 100644
--- a/pkgs/applications/office/super-productivity/default.nix
+++ b/pkgs/applications/office/super-productivity/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "super-productivity";
-  version = "7.12.2";
+  version = "7.13.1";
 
   src = fetchurl {
     url = "https://github.com/johannesjo/super-productivity/releases/download/v${version}/superProductivity-${version}.AppImage";
-    sha256 = "sha256-iWKe4l3n5e0CWd2h+tUtbPfmTznJb+UuKo3shAUDs1E=";
+    hash = "sha256-ZZnyPdwzIX0WNywcD2uYxaDG/cbgU8nyiwe0r3YIrs0=";
     name = "${pname}-${version}.AppImage";
   };
 
