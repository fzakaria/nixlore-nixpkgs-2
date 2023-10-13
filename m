From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsForQt5.accounts-qml-module: 0.7-unstable-2022-10-12 -> 0.7-unstable-2022-10-28
Date: Fri, 13 Oct 2023 14:18:53 +0000
Message-ID: <260897.patch.ff0d76d7e95d@nixpkgs.nixlore.dev>
In-Reply-To: <260897@nixpkgs.nixlore.dev>
References: <260897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260897/commits/ff0d76d7e95d9d46d5f2a6b6cb8a47867b0dd505
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/accounts-qml-module/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/accounts-qml-module/default.nix b/pkgs/development/libraries/accounts-qml-module/default.nix
index 8be5ac1b6306..aa68cb105af3 100644
--- a/pkgs/development/libraries/accounts-qml-module/default.nix
+++ b/pkgs/development/libraries/accounts-qml-module/default.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "accounts-qml-module";
-  version = "0.7-unstable-2022-10-12";
+  version = "0.7-unstable-2022-10-28";
 
   src = fetchFromGitLab {
     owner = "accounts-sso";
     repo = "accounts-qml-module";
-    rev = "4119d52cb969b57fcab63f6bdf543e73c9c17092";
-    hash = "sha256-oixpmNJfmaPqQeAlPuKh+yj2PkXza0EHqF34Do3y4Fk=";
+    rev = "05e79ebbbf3784a87f72b7be571070125c10dfe3";
+    hash = "sha256-ZpnkZauowLPBnO3DDDtG/x07XoQGVNqEF8AQB5TZK84=";
   };
 
   postPatch = ''
