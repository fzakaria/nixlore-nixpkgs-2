From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/34] lomiri.cmake-extras: Fix typo
Date: Mon, 04 Jan 2021 02:49:48 +0000
Message-ID: <108366.patch.34aee76c4cce@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/34aee76c4cce05b7943c33d34799dcaf594d9ea6
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/cmake-extras/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/lomiri/cmake-extras/default.nix b/pkgs/desktops/lomiri/cmake-extras/default.nix
index 5c9df0584fca..c8bb52061402 100644
--- a/pkgs/desktops/lomiri/cmake-extras/default.nix
+++ b/pkgs/desktops/lomiri/cmake-extras/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     description = "A collection of add-ons for the CMake build tool";
     homepage = "https://gitlab.com/ubports/core/cmake-extras";
     license = licenses.gpl3Only;
-    maintainers = with maintianers; [ OPNA2608 ];
+    maintainers = with maintainers; [ OPNA2608 ];
     platforms = platforms.linux;
   };
 }
